import 'package:freezed_annotation/freezed_annotation.dart';

import 'default_constant_values.dart';
import 'default_constant_values.dart' as values;

part 'default_constant_shadow.freezed.dart';

const origin = Point<num>(1, label: 'local');

@freezed
abstract class ShadowedDefault with _$ShadowedDefault {
  const factory ShadowedDefault({@importedNamedObject Point<num> object}) =
      _ShadowedDefault;
}

Object get importedOrigin => values.origin;
