// @dart = 3.12
import 'package:freezed_annotation/freezed_annotation.dart';

@freezed
// ignore: freezed_lint/freezed_missing_private_empty_constructor
class PrivateNamed with _$PrivateNamed {
  const PrivateNamed._({required this._value});

  const factory PrivateNamed({required int value}) = _PrivateNamed;

  final int _value;

  int get doubled => _value * 2;
}

// fake generated code:

mixin _$PrivateNamed {}

class _PrivateNamed extends PrivateNamed {
  const _PrivateNamed({required super.value}) : super._();
}
