import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:freezed/builder.dart';
import 'package:test/test.dart';

const _freezed = 'package:freezed_annotation/freezed_annotation.dart';
const _json = 'package:json_annotation/json_annotation.dart';

const _fromJson =
    r'factory Model.fromJson(Map<String, dynamic> json) => _$ModelFromJson(json);';

const _model =
    '''
@freezed
abstract class Model with _\$Model {
  factory Model(int a) = _Model;
  $_fromJson
}
''';

/// Generates `lib/model.dart` and returns the logged warnings.
Future<List<String>> _warnings(
  String imports,
  String source, {
  Map<String, String> otherLibraries = const {},
  Map<String, Object?> options = const {},
}) async {
  final readerWriter = TestReaderWriter(rootPackage: 'freezed');
  await readerWriter.testing.loadIsolateSources();

  final warnings = <String>[];
  final result = await testBuilder(
    freezed(BuilderOptions(options)),
    {
      for (final MapEntry(key: name, value: source) in otherLibraries.entries)
        'freezed|lib/$name.dart': source,
      'freezed|lib/model.dart':
          '''
$imports
part 'model.freezed.dart';

$source
''',
    },
    generateFor: {'freezed|lib/model.dart'},
    readerWriter: readerWriter,
    onLog: (log) {
      // Logged by the resolver when the SDK is newer than package:analyzer.
      if (log.message.startsWith('SDK language version')) return;
      if (log.level.name == 'WARNING') warnings.add(log.message);
    },
  );
  expect(result.succeeded, isTrue, reason: result.errors.join('\n'));

  return warnings;
}

void main() {
  group('warns once if JsonSerializable is hidden', () {
    for (final (imports, export) in [
      ("import '$_freezed' show freezed;", ''),
      ("import '$_freezed' hide JsonSerializable;", ''),
      ("import '$_freezed' hide JsonSerializable;\nimport '$_json';", ''),
      ("import 'export.dart';", "export '$_freezed' show freezed;"),
      (
        "import 'export.dart';",
        "import '$_freezed';\nconst freezed = Freezed();",
      ),
    ]) {
      test('$imports $export', () async {
        final warnings = await _warnings(
          imports,
          _model,
          otherLibraries: {'export': export},
        );

        expect(warnings, [
          allOf(
            contains('package:freezed/model.dart'),
            contains(r'`_$ModelFromJson` was not generated for `Model`'),
            contains("Import '$_freezed' without `show`, `hide` or `as`."),
            contains('hide the name in the other import'),
            contains('use `@Freezed(fromJson: false)`'),
          ),
        ]);
      });
    }

    test('for each class', () async {
      final warnings = await _warnings("import '$_freezed' show freezed;", r'''
@freezed
sealed class Union with _$Union {
  factory Union.first(String a) = First;
  factory Union.second(int b, bool c) = Second;
  factory Union.fromJson(Map<String, dynamic> json) => _$UnionFromJson(json);
}

@freezed
abstract class Generic<T> with _$Generic<T> {
  factory Generic(int a) = _Generic<T>;
  factory Generic.fromJson(Map<String, dynamic> json) =>
      _$GenericFromJson<T>({...json});
}

@freezed
abstract class Redirect with _$Redirect {
  factory Redirect(int a) = Target;
  factory Redirect.fromJson(Map<String, dynamic> json) =>
      _$TargetFromJson(json);
}

@freezed
abstract class NoJson with _$NoJson {
  factory NoJson(int a) = _NoJson;
}
''');

      expect(warnings, [
        contains(r'`_$UnionFromJson` was not generated for `Union`'),
        contains(r'`_$GenericFromJson` was not generated for `Generic`'),
        contains(r'`_$TargetFromJson` was not generated for `Redirect`'),
      ]);
    });
  });

  group('does not warn if', () {
    const hidden = "import '$_freezed' hide JsonSerializable;";
    const constant = {
      'constant': "import '$_json';\nconst serializable = JsonSerializable();",
    };

    test('JsonSerializable is visible', () async {
      for (final imports in [
        "import '$_freezed';",
        "import '$_freezed' show freezed, JsonSerializable;",
        "import '$_json';\nimport '$_freezed' show freezed;",
        "import '$_json' as j;\nimport '$_freezed' show freezed;",
        "import 'export.dart';",
      ]) {
        final warnings = await _warnings(
          imports,
          _model,
          otherLibraries: {'export': "export '$_freezed';"},
        );
        expect(warnings, isEmpty, reason: imports);
      }
    });

    test('fromJson does not need generated code', () async {
      for (final fromJson in [
        '',
        'factory Model.fromJson(Map<String, dynamic> json) => Model(1);',
        'factory Model.fromJson(Map<String, dynamic> json) { return Model(1); }',
      ]) {
        final warnings = await _warnings(hidden, '''
@freezed
abstract class Model with _\$Model {
  factory Model(int a) = _Model;
  $fromJson
}
''');
        expect(warnings, isEmpty, reason: fromJson);
      }
    });

    test('the function is handwritten', () async {
      final warnings = await _warnings(hidden, '''
$_model
Model _\$ModelFromJson(Map<String, dynamic> json) => Model(1);
''');
      expect(warnings, isEmpty);
    });

    test('fromJson is disabled', () async {
      expect(
        await _warnings(
          hidden,
          _model.replaceFirst('@freezed', '@Freezed(fromJson: false)'),
        ),
        isEmpty,
      );
      expect(
        await _warnings(hidden, _model, options: {'from_json': false}),
        isEmpty,
      );
    });

    test('json_serializable generates the function', () async {
      for (final source in [
        // On the constructor
        _model.replaceFirst('factory', '@serializable\n  factory'),
        // On a class without generated subclasses
        '''
@freezed
@serializable
class Model with _\$Model {
  Model(this.a);
  final int a;
  $_fromJson
}
''',
        // On a handwritten subclass
        '''
$_model
@serializable
class _Model implements Model {
  _Model(this.a);
  final int a;
}
''',
      ]) {
        final warnings = await _warnings(
          "$hidden\nimport 'constant.dart';",
          source,
          otherLibraries: constant,
        );
        expect(warnings, isEmpty, reason: source);
      }
    });

    test('the class has nothing to generate', () async {
      final warnings = await _warnings(hidden, '''
@freezed
class Model with _\$Model {
  Model(this.a);
  final int a;
  $_fromJson
}
''');
      expect(warnings, isEmpty);
    });
  });
}
