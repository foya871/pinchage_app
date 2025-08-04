import 'package:json2dart_safe/json2dart.dart';

class IntegralDetailListModel{
  int? amount;
  String? desc;
  int? mark;
  String? productName;

  IntegralDetailListModel({this.amount,this.desc,this.mark,this.productName,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('amount',this.amount)
      ..put('desc',this.desc)
      ..put('mark',this.mark)
      ..put('productName',this.productName);
  }

  IntegralDetailListModel.fromJson(Map<String, dynamic> json) {
    this.amount=json.asInt('amount');
    this.desc=json.asString('desc');
    this.mark=json.asInt('mark');
    this.productName=json.asString('productName');
  }

  static IntegralDetailListModel toBean(Map<String, dynamic> json) => IntegralDetailListModel.fromJson(json);
}