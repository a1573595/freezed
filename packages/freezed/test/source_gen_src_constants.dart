import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';

const _private = 42;

const defaultPrivate = Default(_private);
const defaultPrivateConstructor = Default(PrivateDefaults._());
const defaultNotImported = Default(pi);

class PrivateDefaults {
  const PrivateDefaults._();

  static const _size = 1;
  static const size = Default(_size);
}
