import 'package:freezed_annotation/freezed_annotation.dart';

@freezed
// ignore: freezed_lint/freezed_missing_private_empty_constructor
class UnmatchedPositional with _$UnmatchedPositional {
  const UnmatchedPositional._(this.value);

  const factory UnmatchedPositional.first(int value) = _First;
  const factory UnmatchedPositional.second() = _Second;

  final int value;
}

@freezed
// ignore: freezed_lint/freezed_missing_private_empty_constructor
class UnmatchedFromJson with _$UnmatchedFromJson {
  const UnmatchedFromJson._(this.value);

  const factory UnmatchedFromJson(int value) = _UnmatchedFromJson;
  factory UnmatchedFromJson.fromJson(Map<String, Object?> json) =
      _UnmatchedFromJson.fromJson;

  final int value;
}

@freezed
// ignore: freezed_lint/freezed_missing_private_empty_constructor
class PositionalForNamed with _$PositionalForNamed {
  const PositionalForNamed._(this.value);

  const factory PositionalForNamed({required int value}) = _PositionalForNamed;

  final int value;
}

@freezed
// ignore: freezed_lint/freezed_missing_private_empty_constructor
class UnmatchedRequiredNamed with _$UnmatchedRequiredNamed {
  const UnmatchedRequiredNamed._({required this.value});

  const factory UnmatchedRequiredNamed(int other) = _UnmatchedRequiredNamed;

  final int value;
}

@freezed
// ignore: freezed_lint/freezed_missing_private_empty_constructor
class PrivateFactory with _$PrivateFactory {
  const factory PrivateFactory(int value) = _PrivateFactory;

  factory PrivateFactory._(int value) => PrivateFactory(value);

  static PrivateFactory zero() => PrivateFactory._(0);

  void method() {
    print('hello world');
  }
}

@freezed
// ignore: freezed_lint/freezed_missing_private_empty_constructor
class BeforeCodeGeneration with _$BeforeCodeGeneration {
  const BeforeCodeGeneration._(this.value);

  // ignore: redirect_to_non_class
  const factory BeforeCodeGeneration() = _BeforeCodeGeneration;

  static const zero = BeforeCodeGeneration._(0);

  final int value;
}

// fake generated code:

mixin _$UnmatchedPositional {}
mixin _$UnmatchedFromJson {}
mixin _$PositionalForNamed {}
mixin _$UnmatchedRequiredNamed {}
mixin _$PrivateFactory {}
mixin _$BeforeCodeGeneration {}

class _First extends UnmatchedPositional {
  const _First(super.value) : super._();
}

class _Second extends UnmatchedPositional {
  const _Second() : super._(0);
}

class _UnmatchedFromJson extends UnmatchedFromJson {
  const _UnmatchedFromJson(super.value) : super._();
  _UnmatchedFromJson.fromJson(Map<String, Object?> json)
    : super._(json['value']! as int);
}

class _PositionalForNamed extends PositionalForNamed {
  const _PositionalForNamed({required int value}) : super._(value);
}

class _UnmatchedRequiredNamed extends UnmatchedRequiredNamed {
  const _UnmatchedRequiredNamed(this.other) : super._(value: 0);

  final int other;
}

class _PrivateFactory implements PrivateFactory {
  const _PrivateFactory(this.value);

  final int value;

  @override
  void method() {}
}
