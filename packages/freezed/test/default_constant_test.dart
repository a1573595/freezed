import 'dart:io';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:test/test.dart';

import 'integration/default_constant.dart';
import 'integration/default_constant_prefixed_values.dart';
import 'integration/default_constant_shadow.dart' as shadow;
import 'integration/default_constant_values.dart';

Matcher isDefaultOf(Default constant) => same(constant.defaultValue);

void main() {
  group('@Default stored in a constant', () {
    test('supports constants from the same file', () {
      const value = SameFileDefault();

      expect(value.boolean, isFalse);
      expect(value.nullable, isNull);
      expect(value.integer, -42);
      expect(value.decimal, 4.0);
      expect(value.infinity, double.infinity);
      expect(value.string, r"$5 'C:\new'");
      expect(value.multilineString, 'a\nb');
      expect(value.type, int);
      expect(value.function, isDefaultOf(defaultFunction));
      expect(value.record, (1, path: r'C:\new'));
      expect(value.object, isDefaultOf(defaultObject));
      expect(value.size, Size.small);
      expect(value.staticSize, Size.large);
      expect(value.union, isDefaultOf(defaultFreezed));
    });

    test('supports collections', () {
      const value = CollectionDefault();

      expect(value.list, isDefaultOf(defaultList));
      expect(value.untypedList, same(const <String>[]));
      expect(value.set, isDefaultOf(defaultSet));
      expect(value.map, isDefaultOf(defaultMap));
      expect(value.untypedMap, same(const <String, int>{}));
      expect(value.object, isDefaultOf(defaultSet));
      expect(value.conditional, isDefaultOf(defaultConditional));
      expect(value.imported, isDefaultOf(importedList));
    });

    test('supports constants from another file', () {
      const value = ImportedDefault();

      expect(value.boolean, isFalse);
      expect(value.string, importedString.defaultValue);
      expect(value.interpolation, '8 9');
      expect(value.size, Size.large);
      expect(value.aliasedSize, Size.large);
      expect(value.object, isDefaultOf(importedObject));
      expect(value.namedObject, isDefaultOf(importedNamedObject));
      expect(value.token, isDefaultOf(importedStaticField));
      expect(value.shape, isDefaultOf(importedFactory));
      expect(value.environment, isDefaultOf(importedEnvironment));
      expect(value.staticSize, Size.large);
    });

    test('supports constants imported with a prefix', () {
      const value = PrefixedDefault();

      expect(value.string, 'prefixed');
      expect(value.interpolation, '3');
      expect(value.object, isDefaultOf(prefixedObject));
      expect(value.nested, isDefaultOf(prefixedObjectWithPrefix));
      expect(value.labels, isDefaultOf(prefixedLabels));
      expect(value.types, isDefaultOf(prefixedTypes));
      expect(value.color, Color.blue);
      expect(value.colors, [Color.blue]);
      expect(value.size, Size.large);
    });

    test('is not confused by a local declaration with the same name', () {
      const value = shadow.ShadowedDefault();

      expect(value.object, same(shadow.importedOrigin));
    });

    test('is not evaluated during generation', () {
      final source = File('test/integration/default_constant.freezed.dart')
          .readAsStringSync();

      expect(source, contains('this.environment = !isProduct'));
    });

    test('supports unions', () {
      expect(const UnionDefault.a().value, -42);
      expect(const UnionDefault.b().value, -42);
    });

    test('is used by fromJson when the key is missing', () {
      final value = JsonDefault.fromJson({});

      expect(value.boolean, isFalse);
      expect(value.string, r"$5 'C:\new'");
      expect(value.list, [1, 2.5]);
      expect(value.untypedList, isEmpty);
      expect(value.map, {
        r'$key': [r'C:\new'],
      });
      expect(value.size, Size.large);
      expect(value.prefixed, 'prefixed');
      expect(value.explicitJsonKey, 21);
      expect(const JsonDefault().explicitJsonKey, -42);
    });
  });

  test('@Default can be prefixed or aliased', () {
    const value = PrefixedAnnotation();

    expect(value.integer, 42);
    expect(value.list, [42]);
    expect(value.string, '(a)');
  });
}
