import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/token.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:source_gen/source_gen.dart';

/// Returns the source of the value given to `Default` by [constant], such that
/// it can be used as the default value of [parameter].
///
/// The expression is copied instead of evaluated, because evaluating it would
/// freeze values such as `bool.fromEnvironment`.
String defaultConstantSource(
  VariableElement constant,
  FormalParameterElement parameter,
) {
  final initializer = constant.constantInitializer;
  final aliased = switch (initializer) {
    Identifier(:final element) => element,
    PropertyAccess(:final propertyName) => propertyName.element,
    _ => null,
  };
  if (aliased case PropertyAccessorElement(:final variable)) {
    return defaultConstantSource(variable, parameter);
  }

  // The elements model has no offsets, so the expression is parsed again.
  final unit = parseString(content: 'final _ = ${initializer?.toSource()};');
  final declaration =
      unit.unit.declarations.single as TopLevelVariableDeclaration;
  final arguments = switch (declaration
      .variables
      .variables
      .single
      .initializer) {
    MethodInvocation(:final argumentList) => argumentList.arguments,
    InstanceCreationExpression(:final argumentList) => argumentList.arguments,
    _ => throw InvalidGenerationSourceError(
      '`${constant.name}` must be defined as `Default(...)`.',
      element: parameter,
    ),
  };

  return _rewrite(arguments.single, unit.content, constant, parameter);
}

String _rewrite(
  AstNode expression,
  String content,
  VariableElement constant,
  FormalParameterElement parameter,
) {
  final missingConsts = <int>{};
  final labels = <int>{};
  _inspect(expression, missingConsts, labels, isConst: false);

  final result = StringBuffer();
  var offset = expression.offset;
  void replace(int start, int end, String replacement) {
    result
      ..write(content.substring(offset, start))
      ..write(replacement);
    offset = end;
  }

  final isSameLibrary = constant.library == parameter.library;
  final end = expression.endToken.next!;
  for (var token = expression.beginToken; token != end; token = token.next!) {
    if (missingConsts.contains(token.offset)) {
      replace(token.offset, token.offset, 'const ');
    }
    if (!token.isIdentifier || labels.contains(token.offset)) continue;

    final previous = token.previous!;
    final isReference =
        previous.type != TokenType.PERIOD && previous.type != TokenType.HASH;
    var element = isReference ? _lookup(token.lexeme, constant) : null;
    if (token.lexeme.startsWith('_') &&
        element is! PrefixElement &&
        !isSameLibrary) {
      throw _notAccessible(token.lexeme, constant, parameter);
    }
    if (!isReference) continue;

    final start = token.offset;
    if (element is PrefixElement) {
      token = token.next!.next!;
      element = element.scope.lookup(token.lexeme).getter;
    }
    if (element == null) {
      if (isSameLibrary || token.isKeyword) continue;
      throw _notAccessible(token.lexeme, constant, parameter);
    }

    final name = _nameOf(element, constant, parameter);
    final needsBraces =
        previous.type == TokenType.STRING_INTERPOLATION_IDENTIFIER &&
        name.contains('.');
    replace(start, token.end, needsBraces ? '{$name}' : name);
  }
  result.write(content.substring(offset, expression.end));
  return result.toString();
}

/// Finds what [name] refers to where [constant] is declared.
Element? _lookup(String name, VariableElement constant) {
  if (constant.enclosingElement case final InstanceElement enclosing) {
    final member = enclosing.getGetter(name) ?? enclosing.getMethod(name);
    if (member != null) return member;
  }
  return constant.firstFragment.libraryFragment!.scope.lookup(name).getter;
}

/// How to refer to [element] from the library of [parameter].
String _nameOf(
  Element element,
  VariableElement constant,
  FormalParameterElement parameter,
) {
  final name = element.name!;
  if (element.enclosingElement case final InstanceElement enclosing) {
    return '${_nameOf(enclosing, constant, parameter)}.$name';
  }

  final library = parameter.library!.firstFragment;
  if (library.scope.lookup(name).getter == element) return name;
  for (final prefix in library.prefixes) {
    if (prefix.scope.lookup(name).getter == element) {
      return '${prefix.name}.$name';
    }
  }

  throw _notAccessible(name, constant, parameter);
}

InvalidGenerationSourceError _notAccessible(
  String name,
  VariableElement constant,
  FormalParameterElement parameter,
) {
  return InvalidGenerationSourceError(
    'The default value `${constant.name}` uses `$name`, which cannot be '
    'referenced from this library. Make sure that it is public, imported, '
    'not generated and not hidden by another declaration.',
    element: parameter,
  );
}

/// Collects the offsets of the expressions which were implicitly `const` inside
/// of the constant, and of the names which do not refer to a declaration.
void _inspect(
  AstNode node,
  Set<int> missingConsts,
  Set<int> labels, {
  required bool isConst,
}) {
  final label = switch (node) {
    NamedArgument(:final name) => name,
    RecordLiteralNamedField(:final name) => name,
    RecordTypeAnnotationField(:final name) => name,
    FormalParameter(:final name) => name,
    _ => null,
  };
  if (label != null) labels.add(label.offset);

  final (needsConst, keyword) = switch (node) {
    MethodInvocation(target: null, methodName: Identifier(name: 'identical')) =>
      (false, null),
    MethodInvocation() => (true, null),
    InstanceCreationExpression(:final keyword) => (true, keyword),
    TypedLiteral(:final constKeyword) => (true, constKeyword),
    RecordLiteral(:final constKeyword) => (true, constKeyword),
    _ => (false, null),
  };
  if (needsConst && !isConst && keyword == null) missingConsts.add(node.offset);

  for (final child in node.childEntities.whereType<AstNode>()) {
    _inspect(child, missingConsts, labels, isConst: isConst || needsConst);
  }
}
