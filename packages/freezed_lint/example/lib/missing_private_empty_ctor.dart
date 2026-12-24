import 'package:freezed_annotation/freezed_annotation.dart';

part 'missing_private_empty_ctor.freezed.dart';

@freezed
abstract class HasPrivateCtor with _$HasPrivateCtor {
  const HasPrivateCtor._();

  const factory HasPrivateCtor() = _HasPrivateCtor;

  void method() {
    print('hello world');
  }
}

@freezed
abstract class WithStaticElements with _$WithStaticElements {
  static String field = 'field';

  static String get accessor => 'accessor';

  static String method() => 'method';

  const factory WithStaticElements() = _WithStaticElements;
}

class Base {
  const Base.named(this.value);

  final int value;
}

@freezed
abstract class WithSuperParameter extends Base with _$WithSuperParameter {
  const WithSuperParameter._(super.value) : super.named();

  const factory WithSuperParameter(int value) = _WithSuperParameter;

  int get doubled => value * 2;
}

@freezed
sealed class WithOptionalNamedParameter with _$WithOptionalNamedParameter {
  WithOptionalNamedParameter._({DateTime? time})
    : time = time ?? DateTime.now();

  factory WithOptionalNamedParameter.data(int value, {DateTime? time}) =
      WithOptionalNamedParameterData;
  factory WithOptionalNamedParameter.error(Object error) =
      WithOptionalNamedParameterError;

  final DateTime time;
}

@freezed
class ClassicClass with _$ClassicClass {
  const ClassicClass({required this.name});

  final String name;

  String get greeting => 'Hello $name';

  void method() {
    print(greeting);
  }
}
