// ignore_for_file: prefer_const_constructors
import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:freezed/builder.dart';
import 'package:test/test.dart';

import 'integration/single_case_union_key.dart';

void main() {
  test('toJson includes an explicit unionKey', () {
    expect(SingleCaseKey.text('a').toJson(), {'type': 'text', 'text': 'a'});
    expect(SingleCaseDefaultKey.text('a').toJson(), {
      'runtimeType': 'text',
      'text': 'a',
    });
    expect(SingleCaseFancyKey.text('a').toJson(), {
      r'''$ty"'pe''': 'text',
      'text': 'a',
    });
    expect(SingleCaseOptional.text('a').toJson(), {
      'type': 'text',
      'text': 'a',
    });
  });

  test('toJson includes an explicit @FreezedUnionValue', () {
    expect(SingleCaseValue.text('a').toJson(), {
      'runtimeType': 'TEXT',
      'text': 'a',
    });
    expect(SingleCaseKeyAndValue.text('a').toJson(), {
      'type': 'TEXT',
      'text': 'a',
    });
  });

  test('the value follows the same rules as other unions', () {
    expect(SingleCaseKeyAndCase.textPart('a').toJson(), {
      'type': 'text_part',
      'text': 'a',
    });
    expect(SingleCaseUnnamed('a').toJson(), {'type': 'default', 'text': 'a'});
  });

  test('unionValueCase alone does not add the union key', () {
    expect(SingleCaseOnlyCase.textPart('a').toJson(), {'text': 'a'});
  });

  test('fromJson does not need the union key', () {
    expect(SingleCaseKey.fromJson({'text': 'a'}), SingleCaseKey.text('a'));
    expect(SingleCaseKey.fromJson({'text': 'a'}).toJson(), {
      'type': 'text',
      'text': 'a',
    });
    expect(SingleCaseValue.fromJson({'text': 'a'}), SingleCaseValue.text('a'));
  });

  test('fromJson accepts and preserves unknown union values', () {
    final json = {'type': 'other', 'text': 'a'};

    expect(SingleCaseKey.fromJson(json), SingleCaseKey.text('a'));
    expect(SingleCaseKey.fromJson(json).toJson(), json);
  });

  test('can decode what toJson encodes', () {
    expect(
      SingleCaseKey.fromJson(SingleCaseKey.text('a').toJson()),
      SingleCaseKey.text('a'),
    );
    expect(
      SingleCaseValue.fromJson(SingleCaseValue.text('a').toJson()),
      SingleCaseValue.text('a'),
    );
    expect(
      SingleCaseUnrecognizedKeys.fromJson(
        SingleCaseUnrecognizedKeys.text('a').toJson(),
      ),
      SingleCaseUnrecognizedKeys.text('a'),
    );
  });

  test('supports generics', () {
    final json = SingleCaseGeneric.text(1).toJson((value) => '$value');

    expect(json, {'type': 'text', 'text': '1'});
    expect(
      SingleCaseGeneric.fromJson(json, (json) => int.parse(json! as String)),
      SingleCaseGeneric.text(1),
    );
  });

  test('supports disabling fromJson or toJson', () {
    expect(SingleCaseWithoutFromJson.text('a').toJson(), {
      'type': 'text',
      'text': 'a',
    });
    expect(SingleCaseValueWithoutFromJson.text('a').toJson(), {
      'runtimeType': r'''$te"'xt''',
      'text': 'a',
    });
    expect(
      SingleCaseWithoutToJson.fromJson({'type': 'text', 'text': 'a'}),
      SingleCaseWithoutToJson.text('a'),
    );
  });

  test('does not add the union key if a field already uses it', () {
    expect(SingleCaseFieldName.text('a').toJson(), {'type': 'a'});
    expect(SingleCaseRawFieldName.text('a').toJson(), {r'$kind': 'a'});
    expect(SingleCaseFieldKey.text('a').toJson(), {'type': 'a'});
    expect(SingleCaseReservedName.text('a').toJson(), {r'$type': 'a'});
    expect(SingleCaseDeclaredField(kind: 'a').toJson(), {'type': 'a'});
    expect(SingleCaseFieldRename.text('a').toJson(), {'my_type': 'a'});
    expect(SingleCaseWithMixin.text('a').toJson(), {
      'type': 'mixin',
      'text': 'a',
    });
    expect(SingleCaseMutableField('a').toJson(), {'type': 'base', 'text': 'a'});
    expect(SingleCaseDeclaredFieldKey(kind: 'a').toJson(), {'type': 'a'});
    expect(SingleCaseWithGenericMixin.text('a').toJson(), {
      'type': 'int',
      'text': 'a',
    });
    // Old versions of json_serializable ignore the inherited @JsonKey.
    expect(
      SingleCaseOverriddenGetter('a').toJson()['type'],
      anyOf('override', isNull),
    );
  });

  test('does not read the union key if a field already does', () {
    expect(
      SingleCaseReadOnlyKey.fromJson({'type': 1}),
      SingleCaseReadOnlyKey.text(1),
    );
    expect(SingleCaseReadOnlyKey.text(1).toJson(), isEmpty);
  });

  test(r'does not add the union key if the class has a $type member', () {
    expect(SingleCaseReservedGetter('a').toJson(), {'text': 'a'});
    expect(SingleCaseReservedMethod('a').toJson(), {'text': 'a'});
  });

  test('escapes the union value unless it is already escaped', () {
    expect(SingleCaseEscapedValue.text('a').toJson(), {
      'runtimeType': r"$te'xt\",
      'text': 'a',
    });
    expect(SingleCaseInvalidEscape.text('a').toJson(), {
      'runtimeType': r'te\ut',
      'text': 'a',
    });
    expect(SingleCaseTrailingBackslash.text('a').toJson(), {
      'runtimeType': r'text\',
      'text': 'a',
    });
  });

  test('only skips the union key for getters that are serialized', () {
    expect(SingleCaseGetter('a').toJson(), {'type': 'default', 'text': 'a'});
    expect(SingleCaseGetterInJson('a').toJson(), {
      'type': 'getter',
      'text': 'a',
    });
    expect(SingleCaseGetterWithoutFromJson('a').toJson(), {
      'type': 'getter',
      'text': 'a',
    });
    expect(SingleCaseInheritedGetter('a').toJson(), {
      'type': 'base',
      'text': 'a',
    });
  });

  group('union_key from build.yaml', () {
    late TestReaderWriter readerWriter;

    setUpAll(() async {
      readerWriter = TestReaderWriter(rootPackage: 'a');
      await readerWriter.testing.loadIsolateSources();
    });

    Future<void> generate({
      String annotation = '@freezed',
      String caseAnnotation = '',
      required Matcher matcher,
    }) async {
      final result = await testBuilder(
        freezed(BuilderOptions({'union_key': 'type'})),
        {
          'a|lib/a.dart':
              '''
import 'package:freezed_annotation/freezed_annotation.dart';

part 'a.freezed.dart';
part 'a.g.dart';

$annotation
sealed class A with _\$A {
  $caseAnnotation
  const factory A.text(String text) = AText;

  factory A.fromJson(Map<String, dynamic> json) => _\$AFromJson(json);
}
''',
        },
        outputs: {'a|lib/a.freezed.dart': decodedMatches(matcher)},
        readerWriter: readerWriter,
      );
      expect(result.succeeded, isTrue);
    }

    test('does not add the union key by itself', () async {
      await generate(matcher: isNot(contains(r'$type')));
    });

    test('is used with @FreezedUnionValue', () async {
      await generate(
        caseAnnotation: "@FreezedUnionValue('TEXT')",
        matcher: allOf(
          contains("@JsonKey(name: 'type')"),
          contains(r"$type = $type ?? 'TEXT'"),
        ),
      );
    });

    test('is overridden by an explicit unionKey', () async {
      await generate(
        annotation: "@Freezed(unionKey: 'kind')",
        matcher: contains("@JsonKey(name: 'kind')"),
      );
    });
  });
}
