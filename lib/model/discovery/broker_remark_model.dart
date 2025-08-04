import 'package:json2dart_safe/json2dart.dart';

class BrokerRemarkModel {
  String? appointmentTime;
  String? orderRemarkInfo;
  String? serviceType;
  String? tradeNo;

  BrokerRemarkModel({
    this.appointmentTime,
    this.orderRemarkInfo,
    this.serviceType,
    this.tradeNo,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('appointmentTime', this.appointmentTime)
      ..put('orderRemarkInfo', this.orderRemarkInfo)
      ..put('serviceType', this.serviceType)
      ..put('tradeNo', this.tradeNo);
  }

  BrokerRemarkModel.fromJson(Map<String, dynamic> json) {
    this.appointmentTime = json.asString('appointmentTime');
    this.orderRemarkInfo = json.asString('orderRemarkInfo');
    this.serviceType = json.asString('serviceType');
    this.tradeNo = json.asString('tradeNo');
  }

  static BrokerRemarkModel toBean(Map<String, dynamic> json) =>
      BrokerRemarkModel.fromJson(json);
}
