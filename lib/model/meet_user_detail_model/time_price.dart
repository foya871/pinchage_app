import 'package:json2dart_safe/json2dart.dart';

class TimePrice {
  int? additionalProp1;
  int? additionalProp2;
  int? additionalProp3;

  TimePrice({
    this.additionalProp1,
    this.additionalProp2,
    this.additionalProp3,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('additionalProp1', this.additionalProp1)
      ..put('additionalProp2', this.additionalProp2)
      ..put('additionalProp3', this.additionalProp3);
  }

  TimePrice.fromJson(Map<String, dynamic> json) {
    this.additionalProp1 = json.asInt('additionalProp1');
    this.additionalProp2 = json.asInt('additionalProp2');
    this.additionalProp3 = json.asInt('additionalProp3');
  }

  static TimePrice toBean(Map<String, dynamic> json) =>
      TimePrice.fromJson(json);
}
