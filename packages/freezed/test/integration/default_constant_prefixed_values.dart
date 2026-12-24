import 'package:freezed_annotation/freezed_annotation.dart' as annotation;

import 'default_constant_values.dart' as values;

enum Color { red, blue }

class Box<T> {
  const Box(this.value, {this.color = Color.red});
  const Box.named(this.value, {this.color = Color.red});

  final T value;
  final Color color;
}

const width = 3;

const prefixedString = annotation.Default('prefixed');
const prefixedInterpolation = annotation.Default('$width');
const prefixedColor = annotation.Default(Color.blue);
const prefixedObject = annotation.Default(
  Box<Color>.named(Color.red, color: width > 2 ? Color.blue : Color.red),
);
const color = Color.blue;
const prefixedLabels = annotation.Default((
  width: width,
  box: Box(1, color: color),
));
const prefixedTypes = annotation.Default(
  <void Function(({int width}) color, {Color? width})>[],
);
const prefixedObjectWithPrefix = annotation.Default(
  Box(values.Point<int>(width)),
);

abstract final class PrefixedDefaults {
  static const colors = annotation.Default([Color.blue]);
}
