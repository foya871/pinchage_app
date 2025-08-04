import 'package:json2dart_safe/json2dart.dart';

class TopicModel {
  String? id;
  String? name;
  int? type;

  TopicModel({
    this.id,
    this.name,
    this.type,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('name', name)
      ..put('type', type);
  }

  TopicModel.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    name = json.asString('name');
    type = json.asInt('type');
  }

  static TopicModel toBean(dynamic json) => TopicModel.fromJson(json);
}
