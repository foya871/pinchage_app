import 'package:json2dart_safe/json2dart.dart';

class BgImg {
  String? authKey;
  String? coverImg;
  String? downloadUrl;
  String? id;
  int? playTime;
  int? size;
  int? type;
  String? url;

  BgImg({
    this.authKey,
    this.coverImg,
    this.downloadUrl,
    this.id,
    this.playTime,
    this.size,
    this.type,
    this.url,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('authKey', this.authKey)
      ..put('coverImg', this.coverImg)
      ..put('downloadUrl', this.downloadUrl)
      ..put('id', this.id)
      ..put('playTime', this.playTime)
      ..put('size', this.size)
      ..put('type', this.type)
      ..put('url', this.url);
  }

  BgImg.fromJson(Map<String, dynamic> json) {
    this.authKey = json.asString('authKey');
    this.coverImg = json.asString('coverImg');
    this.downloadUrl = json.asString('downloadUrl');
    this.id = json.asString('id');
    this.playTime = json.asInt('playTime');
    this.size = json.asInt('size');
    this.type = json.asInt('type');
    this.url = json.asString('url');
  }

  static BgImg toBean(Map<String, dynamic> json) => BgImg.fromJson(json);
}
