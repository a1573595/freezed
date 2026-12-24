import 'package:freezed_annotation/freezed_annotation.dart';

part 'single_case_union_key.freezed.dart';
part 'single_case_union_key.g.dart';

@Freezed(unionKey: 'type')
sealed class SingleCaseKey with _$SingleCaseKey {
  const factory SingleCaseKey.text(String text) = SingleCaseKeyText;

  factory SingleCaseKey.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseKeyFromJson(json);
}

@Freezed(unionKey: 'type')
sealed class SingleCaseKeyAndValue with _$SingleCaseKeyAndValue {
  @FreezedUnionValue('TEXT')
  const factory SingleCaseKeyAndValue.text(String text) =
      SingleCaseKeyAndValueText;

  factory SingleCaseKeyAndValue.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseKeyAndValueFromJson(json);
}

@freezed
sealed class SingleCaseValue with _$SingleCaseValue {
  @FreezedUnionValue('TEXT')
  const factory SingleCaseValue.text(String text) = SingleCaseValueText;

  factory SingleCaseValue.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseValueFromJson(json);
}

@Freezed(unionKey: 'runtimeType')
sealed class SingleCaseDefaultKey with _$SingleCaseDefaultKey {
  const factory SingleCaseDefaultKey.text(String text) =
      SingleCaseDefaultKeyText;

  factory SingleCaseDefaultKey.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseDefaultKeyFromJson(json);
}

@Freezed(unionKey: r'''$ty"'pe''')
sealed class SingleCaseFancyKey with _$SingleCaseFancyKey {
  const factory SingleCaseFancyKey.text(String text) = SingleCaseFancyKeyText;

  factory SingleCaseFancyKey.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseFancyKeyFromJson(json);
}

@Freezed(unionKey: 'type', unionValueCase: FreezedUnionCase.snake)
sealed class SingleCaseKeyAndCase with _$SingleCaseKeyAndCase {
  const factory SingleCaseKeyAndCase.textPart(String text) =
      SingleCaseKeyAndCaseTextPart;

  factory SingleCaseKeyAndCase.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseKeyAndCaseFromJson(json);
}

@Freezed(unionValueCase: FreezedUnionCase.snake)
sealed class SingleCaseOnlyCase with _$SingleCaseOnlyCase {
  const factory SingleCaseOnlyCase.textPart(String text) =
      SingleCaseOnlyCaseTextPart;

  factory SingleCaseOnlyCase.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseOnlyCaseFromJson(json);
}

@Freezed(unionKey: 'type')
abstract class SingleCaseUnnamed with _$SingleCaseUnnamed {
  const factory SingleCaseUnnamed(String text) = _SingleCaseUnnamed;

  factory SingleCaseUnnamed.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseUnnamedFromJson(json);
}

@Freezed(unionKey: 'type')
sealed class SingleCaseOptional with _$SingleCaseOptional {
  const factory SingleCaseOptional.text([String? text]) =
      SingleCaseOptionalText;

  factory SingleCaseOptional.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseOptionalFromJson(json);
}

@Freezed(unionKey: 'type')
sealed class SingleCaseUnrecognizedKeys with _$SingleCaseUnrecognizedKeys {
  @JsonSerializable(disallowUnrecognizedKeys: true)
  const factory SingleCaseUnrecognizedKeys.text(String text) =
      SingleCaseUnrecognizedKeysText;

  factory SingleCaseUnrecognizedKeys.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseUnrecognizedKeysFromJson(json);
}

@Freezed(unionKey: 'type', genericArgumentFactories: true)
sealed class SingleCaseGeneric<T> with _$SingleCaseGeneric<T> {
  const factory SingleCaseGeneric.text(T text) = SingleCaseGenericText<T>;

  factory SingleCaseGeneric.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) => _$SingleCaseGenericFromJson(json, fromJsonT);
}

@Freezed(unionKey: 'type', toJson: false)
sealed class SingleCaseWithoutToJson with _$SingleCaseWithoutToJson {
  const factory SingleCaseWithoutToJson.text(String text) =
      SingleCaseWithoutToJsonText;

  factory SingleCaseWithoutToJson.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseWithoutToJsonFromJson(json);
}

@Freezed(unionKey: 'type', fromJson: false, toJson: true)
sealed class SingleCaseWithoutFromJson with _$SingleCaseWithoutFromJson {
  const factory SingleCaseWithoutFromJson.text(String text) =
      SingleCaseWithoutFromJsonText;
}

@Freezed(fromJson: false, toJson: true)
sealed class SingleCaseValueWithoutFromJson
    with _$SingleCaseValueWithoutFromJson {
  @FreezedUnionValue(r'''$te"'xt''')
  const factory SingleCaseValueWithoutFromJson.text(String text) =
      SingleCaseValueWithoutFromJsonText;
}

@Freezed(unionKey: 'type')
sealed class SingleCaseFieldName with _$SingleCaseFieldName {
  const factory SingleCaseFieldName.text(String type) = SingleCaseFieldNameText;

  factory SingleCaseFieldName.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseFieldNameFromJson(json);
}

@Freezed(unionKey: r'$kind')
sealed class SingleCaseRawFieldName with _$SingleCaseRawFieldName {
  const factory SingleCaseRawFieldName.text(String $kind) =
      SingleCaseRawFieldNameText;

  factory SingleCaseRawFieldName.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseRawFieldNameFromJson(json);
}

@Freezed(unionKey: 'type')
sealed class SingleCaseFieldKey with _$SingleCaseFieldKey {
  const factory SingleCaseFieldKey.text(@JsonKey(name: 'type') String kind) =
      SingleCaseFieldKeyText;

  factory SingleCaseFieldKey.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseFieldKeyFromJson(json);
}

@Freezed(unionKey: 'type')
sealed class SingleCaseReservedName with _$SingleCaseReservedName {
  const factory SingleCaseReservedName.text(String $type) =
      SingleCaseReservedNameText;

  factory SingleCaseReservedName.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseReservedNameFromJson(json);
}

@Freezed(unionKey: 'type')
abstract class SingleCaseGetter with _$SingleCaseGetter {
  const SingleCaseGetter._();
  const factory SingleCaseGetter(String text) = _SingleCaseGetter;

  factory SingleCaseGetter.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseGetterFromJson(json);

  String get type => 'getter';
}

@Freezed(unionKey: 'type')
abstract class SingleCaseGetterInJson with _$SingleCaseGetterInJson {
  const SingleCaseGetterInJson._();
  const factory SingleCaseGetterInJson(String text) = _SingleCaseGetterInJson;

  factory SingleCaseGetterInJson.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseGetterInJsonFromJson(json);

  @JsonKey(includeToJson: true)
  String get type => 'getter';
}

@Freezed(unionKey: 'type', fromJson: false, toJson: true)
abstract class SingleCaseGetterWithoutFromJson
    with _$SingleCaseGetterWithoutFromJson {
  const SingleCaseGetterWithoutFromJson._();
  const factory SingleCaseGetterWithoutFromJson(String text) =
      _SingleCaseGetterWithoutFromJson;

  String get type => 'getter';
}

abstract class SingleCaseBase {
  const SingleCaseBase();

  @JsonKey(includeToJson: true)
  String get type => 'base';
}

@Freezed(unionKey: 'type')
abstract class SingleCaseInheritedGetter extends SingleCaseBase
    with _$SingleCaseInheritedGetter {
  const SingleCaseInheritedGetter._();
  const factory SingleCaseInheritedGetter(String text) =
      _SingleCaseInheritedGetter;

  factory SingleCaseInheritedGetter.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseInheritedGetterFromJson(json);
}

@Freezed(unionKey: 'type')
abstract class SingleCaseDeclaredField with _$SingleCaseDeclaredField {
  const SingleCaseDeclaredField._({required this.kind});
  const factory SingleCaseDeclaredField({required String kind}) =
      _SingleCaseDeclaredField;

  factory SingleCaseDeclaredField.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseDeclaredFieldFromJson(json);

  @JsonKey(name: 'type')
  final String kind;
}

@Freezed(unionKey: 'type')
abstract class SingleCaseDeclaredFieldKey with _$SingleCaseDeclaredFieldKey {
  const SingleCaseDeclaredFieldKey._({required this.kind});
  const factory SingleCaseDeclaredFieldKey({
    @JsonKey(name: 'type') required String kind,
  }) = _SingleCaseDeclaredFieldKey;

  factory SingleCaseDeclaredFieldKey.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseDeclaredFieldKeyFromJson(json);

  final String kind;
}

@Freezed(unionKey: 'type')
sealed class SingleCaseReadOnlyKey with _$SingleCaseReadOnlyKey {
  const factory SingleCaseReadOnlyKey.text(
    @JsonKey(includeToJson: false) int type,
  ) = SingleCaseReadOnlyKeyText;

  factory SingleCaseReadOnlyKey.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseReadOnlyKeyFromJson(json);
}

@Freezed(unionKey: 'my_type')
sealed class SingleCaseFieldRename with _$SingleCaseFieldRename {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory SingleCaseFieldRename.text(String myType) =
      SingleCaseFieldRenameText;

  factory SingleCaseFieldRename.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseFieldRenameFromJson(json);
}

mixin SingleCaseMixin {
  @JsonKey(includeToJson: true)
  String get type => 'mixin';
}

@Freezed(unionKey: 'type')
sealed class SingleCaseWithMixin with _$SingleCaseWithMixin {
  @With<SingleCaseMixin>()
  const factory SingleCaseWithMixin.text(String text) = SingleCaseWithMixinText;

  factory SingleCaseWithMixin.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseWithMixinFromJson(json);
}

mixin SingleCaseGenericMixin<T> {
  @JsonKey(includeToJson: true)
  String get type => '$T';
}

@Freezed(unionKey: 'type')
sealed class SingleCaseWithGenericMixin with _$SingleCaseWithGenericMixin {
  @With.fromString('SingleCaseGenericMixin<int>')
  const factory SingleCaseWithGenericMixin.text(String text) =
      SingleCaseWithGenericMixinText;

  factory SingleCaseWithGenericMixin.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseWithGenericMixinFromJson(json);
}

abstract class SingleCaseMutableBase {
  String type = 'base';
}

@Freezed(unionKey: 'type')
abstract class SingleCaseMutableField extends SingleCaseMutableBase
    with _$SingleCaseMutableField {
  SingleCaseMutableField._();
  factory SingleCaseMutableField(String text) = _SingleCaseMutableField;

  factory SingleCaseMutableField.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseMutableFieldFromJson(json);
}

@Freezed(unionKey: 'type')
abstract class SingleCaseOverriddenGetter extends SingleCaseBase
    with _$SingleCaseOverriddenGetter {
  const SingleCaseOverriddenGetter._();
  const factory SingleCaseOverriddenGetter(String text) =
      _SingleCaseOverriddenGetter;

  factory SingleCaseOverriddenGetter.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseOverriddenGetterFromJson(json);

  @override
  String get type => 'override';
}

@Freezed(unionKey: 'type')
abstract class SingleCaseReservedGetter with _$SingleCaseReservedGetter {
  const SingleCaseReservedGetter._();
  const factory SingleCaseReservedGetter(String text) =
      _SingleCaseReservedGetter;

  factory SingleCaseReservedGetter.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseReservedGetterFromJson(json);

  int get $type => 1;
}

@Freezed(unionKey: 'type')
abstract class SingleCaseReservedMethod with _$SingleCaseReservedMethod {
  const SingleCaseReservedMethod._();
  const factory SingleCaseReservedMethod(String text) =
      _SingleCaseReservedMethod;

  factory SingleCaseReservedMethod.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseReservedMethodFromJson(json);

  int $type() => 1;
}

@freezed
sealed class SingleCaseEscapedValue with _$SingleCaseEscapedValue {
  @FreezedUnionValue(r"\$te\'xt\\")
  const factory SingleCaseEscapedValue.text(String text) =
      SingleCaseEscapedValueText;

  factory SingleCaseEscapedValue.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseEscapedValueFromJson(json);
}

@freezed
sealed class SingleCaseInvalidEscape with _$SingleCaseInvalidEscape {
  @FreezedUnionValue(r'te\ut')
  const factory SingleCaseInvalidEscape.text(String text) =
      SingleCaseInvalidEscapeText;

  factory SingleCaseInvalidEscape.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseInvalidEscapeFromJson(json);
}

@freezed
sealed class SingleCaseTrailingBackslash with _$SingleCaseTrailingBackslash {
  @FreezedUnionValue(r'text\')
  const factory SingleCaseTrailingBackslash.text(String text) =
      SingleCaseTrailingBackslashText;

  factory SingleCaseTrailingBackslash.fromJson(Map<String, dynamic> json) =>
      _$SingleCaseTrailingBackslashFromJson(json);
}
