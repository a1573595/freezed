import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:freezed/builder.dart';
import 'package:test/test.dart';

const _generic = r'''
abstract class A<T> with _$A<T> {
  const factory A(T a) = _A<T>;
  factory A.fromJson(Map<String, dynamic> json, T Function(Object?) fromJsonT) =>
      _$AFromJson(json, fromJsonT);
}
''';

const _nonGeneric = r'''
abstract class A with _$A {
  const factory A(int a) = _A;
  factory A.fromJson(Map<String, dynamic> json) => _$AFromJson(json);
}
''';

void main() {
  Future<String> generate(
    String source, {
    String annotation = '@freezed',
    bool? buildYaml,
  }) async {
    // A shared reader would reuse the output generated with other options.
    final readerWriter = TestReaderWriter(
      rootPackage: 'a',
      flattenOutput: true,
    );
    await readerWriter.testing.loadIsolateSources();

    final result = await testBuilder(
      freezed(
        BuilderOptions({
          if (buildYaml != null) 'generic_argument_factories': buildYaml,
        }),
      ),
      {
        'a|lib/a.dart':
            '''
import 'package:freezed_annotation/freezed_annotation.dart';

part 'a.freezed.dart';
part 'a.g.dart';

$annotation
$source''',
      },
      readerWriter: readerWriter,
      flattenOutput: true,
    );
    expect(result.errors, isEmpty);

    return readerWriter.testing.readString(AssetId('a', 'lib/a.freezed.dart'));
  }

  test('generic_argument_factories applies to generic classes', () async {
    final generated = await generate(_generic, buildYaml: true);

    expect(
      generated,
      allOf(
        contains('T Function(Object?) fromJsonT'),
        contains('toJson(Object? Function(T) toJsonT)'),
        contains('@JsonSerializable(genericArgumentFactories: true)'),
      ),
    );
    expect(
      generated,
      await generate(
        _generic,
        annotation: '@Freezed(genericArgumentFactories: true)',
      ),
    );
  });

  test('is disabled by default', () async {
    expect(await generate(_generic), isNot(contains('fromJsonT')));
  });

  test('@Freezed takes precedence over build.yaml', () async {
    expect(
      await generate(
        _generic,
        annotation: '@Freezed(genericArgumentFactories: false)',
        buildYaml: true,
      ),
      await generate(_generic),
    );
    expect(
      await generate(
        _generic,
        annotation: '@Freezed(genericArgumentFactories: true)',
        buildYaml: false,
      ),
      await generate(
        _generic,
        annotation: '@Freezed(genericArgumentFactories: true)',
      ),
    );
  });

  test('does not change classes without type parameters', () async {
    expect(
      await generate(_nonGeneric, buildYaml: true),
      await generate(_nonGeneric),
    );
  });
}
