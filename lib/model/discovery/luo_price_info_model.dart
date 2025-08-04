import 'package:json2dart_safe/json2dart.dart';

class LuoPriceInfoModel {
  Map? extraItemPrice;
  List<TimePriceRange>? timePriceRange;

  LuoPriceInfoModel({
    this.extraItemPrice,
    this.timePriceRange,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('extraItemPrice', this.extraItemPrice)
      ..put('timePriceRange',
          this.timePriceRange?.map((v) => v.toJson()).toList());
  }

  LuoPriceInfoModel.fromJson(Map<String, dynamic> json) {
    extraItemPrice = json['extraItemPrice'];
    this.timePriceRange = json.asList<TimePriceRange>(
        'timePriceRange', (v) => TimePriceRange.fromJson(v));
  }

  static LuoPriceInfoModel toBean(Map<String, dynamic> json) =>
      LuoPriceInfoModel.fromJson(json);
}

class TimePriceRange {
  int? endPrice;
  int? minutes;
  int? startPrice;

  TimePriceRange({
    this.endPrice,
    this.minutes,
    this.startPrice,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('endPrice', this.endPrice)
      ..put('minutes', this.minutes)
      ..put('startPrice', this.startPrice);
  }

  TimePriceRange.fromJson(Map<dynamic, dynamic> json) {
    this.endPrice = json.asInt('endPrice');
    this.minutes = json.asInt('minutes');
    this.startPrice = json.asInt('startPrice');
  }
}
