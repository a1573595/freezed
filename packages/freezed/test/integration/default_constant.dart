import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart' as annotation;

import 'default_constant_prefixed_values.dart' as prefix;
import 'default_constant_values.dart';
import 'default_constant_values.dart' as prefix show ImportedDefaults;

part 'default_constant.freezed.dart';
part 'default_constant.g.dart';

typedef DefaultAlias = Default;

const _privateInt = -42;

const defaultFalse = Default(false);
const defaultNull = Default(null);
const defaultInt = Default(_privateInt);
const defaultDouble = Default(4.0);
const defaultInfinity = Default(double.infinity);
const defaultString = Default(r"$5 'C:\new'");
const defaultMultilineString = Default('''
a
b''');
const defaultType = Default(int);
const defaultFunction = Default(identity<int>);
const defaultList = Default(<num>[1, 2.5]);
const defaultUntypedList = Default([]);
const defaultUntypedMap = Default({});
const defaultSet = Default(<String>{});
const defaultMap = Default(<String, List<String>>{
  r'$key': [r'C:\new'],
});
const defaultRecord = Default((1, path: r'C:\new'));
const defaultObject = Default(Point<int>(1, label: r'C:\new'));
const defaultEnum = Default(Size.small);
const defaultFreezed = Default(UnionDefault.a(3));
const defaultConditional = Default(isProduct ? [1] : [2]);

T identity<T>(T value) => value;

abstract final class Defaults {
  static const _size = Size.large;
  static const size = Default(_size);
}

@freezed
abstract class SameFileDefault with _$SameFileDefault {
  const factory SameFileDefault({
    @defaultFalse bool boolean,
    @defaultNull int? nullable,
    @defaultInt int integer,
    @defaultDouble double decimal,
    @defaultInfinity double infinity,
    @defaultString String string,
    @defaultMultilineString String multilineString,
    @defaultType Type type,
    @defaultFunction int Function(int) function,
    @defaultRecord (int, {String path}) record,
    @defaultObject Point<int> object,
    @defaultEnum Size size,
    @Defaults.size Size staticSize,
    @defaultFreezed UnionDefault union,
  }) = _SameFileDefault;
}

@Freezed(makeCollectionsUnmodifiable: false)
abstract class CollectionDefault with _$CollectionDefault {
  const factory CollectionDefault({
    @defaultList List<num> list,
    @defaultUntypedList List<String> untypedList,
    @defaultSet Set<String> set,
    @defaultMap Map<String, List<String>> map,
    @defaultUntypedMap Map<String, int> untypedMap,
    @defaultSet Object object,
    @defaultConditional List<int> conditional,
    @importedList List<Point<num>> imported,
  }) = _CollectionDefault;
}

@freezed
abstract class ImportedDefault with _$ImportedDefault {
  const factory ImportedDefault([
    @importedBool bool boolean,
    @importedString String string,
    @importedInterpolation String interpolation,
    @importedEnum Size size,
    @importedAlias Size aliasedSize,
    @importedObject Point<num> object,
    @importedNamedObject Point<num> namedObject,
    @importedStaticField Token token,
    @importedFactory Shape shape,
    @importedEnvironment bool environment,
    @ImportedDefaults.size Size staticSize,
  ]) = _ImportedDefault;
}

@freezed
abstract class PrefixedDefault with _$PrefixedDefault {
  const factory PrefixedDefault({
    @prefix.prefixedString String string,
    @prefix.prefixedInterpolation String interpolation,
    @prefix.prefixedObject prefix.Box<prefix.Color> object,
    @prefix.prefixedObjectWithPrefix prefix.Box<Point<int>> nested,
    @prefix.prefixedLabels Object labels,
    @prefix.prefixedTypes Object types,
    @prefix.prefixedColor prefix.Color color,
    @prefix.PrefixedDefaults.colors List<prefix.Color> colors,
    @prefix.ImportedDefaults.size Size size,
  }) = _PrefixedDefault;
}

@freezed
abstract class PrefixedAnnotation with _$PrefixedAnnotation {
  const factory PrefixedAnnotation({
    @annotation.Default(42) int integer,
    @annotation.Default(<int>[42]) List<int> list,
    @DefaultAlias('(a)') String string,
  }) = _PrefixedAnnotation;
}

@freezed
sealed class UnionDefault with _$UnionDefault {
  const factory UnionDefault.a([@defaultInt int value]) = UnionDefaultA;
  const factory UnionDefault.b({@defaultInt int value}) = UnionDefaultB;
}

@freezed
abstract class JsonDefault with _$JsonDefault {
  const factory JsonDefault({
    @defaultFalse bool boolean,
    @defaultString String string,
    @defaultList List<num> list,
    @defaultUntypedList List<String> untypedList,
    @defaultMap Map<String, List<String>> map,
    @importedEnum Size size,
    @prefix.prefixedString String prefixed,
    @defaultInt @JsonKey(defaultValue: 21) int explicitJsonKey,
  }) = _JsonDefault;

  factory JsonDefault.fromJson(Map<String, dynamic> json) =>
      _$JsonDefaultFromJson(json);
}
