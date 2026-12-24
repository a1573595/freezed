import 'package:freezed_annotation/freezed_annotation.dart';

enum Size { small, large }

class Point<T> {
  const Point(this.x, {this.label = ''});
  const Point.named(this.x) : label = 'named';

  final T x;
  final String label;
}

class Token {
  const Token._(this.id);

  static const first = Token._('first');

  final String id;
}

abstract class Shape {
  const factory Shape(int side) = Square.doubled;
}

class Square implements Shape {
  const Square(this.side);
  const Square.doubled(int side) : side = side * 2;

  final int side;
}

const origin = Point<num>(0, label: 'imported');
const isProduct = bool.fromEnvironment('dart.vm.product');
const spacing = 8;

const importedBool = Default(false);
const importedString = Default(r'''a'b"c $d ${e} \n''');
const importedInterpolation = Default('$spacing ${spacing + 1}');
const importedEnum = Default(Size.large);
const importedObject = Default(Point<num>.named(1));
const importedNamedObject = Default(origin);
const importedStaticField = Default(Token.first);
const importedFactory = Default(Shape(5));
const importedEnvironment = Default(!isProduct);
const importedList = Default(<Point<num>>[origin, Point(2)]);
const importedAlias = importedEnum;

abstract final class ImportedDefaults {
  static const size = Default(Size.large);
}
