import 'package:json2dart_safe/json2dart.dart';

class ComplaintModel {
  String? createdAt;
  String? info;
  String? releaseUserName;
  String? result;
  int? reason;
  int? status;

  ComplaintModel({
    this.createdAt,
    this.info,
    this.releaseUserName,
    this.result,
    this.reason,
    this.status,
  });

  ComplaintModel.add(String this.info);

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('createdAt', createdAt)
      ..put('info', info)
      ..put('releaseUserName', releaseUserName)
      ..put('result', result)
      ..put('reason', reason)
      ..put('status', status);
  }

  ComplaintModel.fromJson(Map<String, dynamic> json) {
    createdAt = json.asString('createdAt');
    info = json.asString('info');
    releaseUserName = json.asString('releaseUserName');
    result = json.asString('result');
    reason = json.asInt('reason');
    status = json.asInt('status');
  }

  static ComplaintModel toBean(Map<String, dynamic> json) =>
      ComplaintModel.fromJson(json);
}
