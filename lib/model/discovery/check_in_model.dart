import 'package:json2dart_safe/json2dart.dart';

class CheckinModel {
  bool? checked;
  int? checkinDays;
  List<CheckinResList>? checkinResList;

  CheckinModel({
    this.checked,
    this.checkinDays,
    this.checkinResList,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('checked', this.checked)
      ..put('checkinDays', this.checkinDays)
      ..put('checkinResList',
          this.checkinResList?.map((v) => v.toJson()).toList());
  }

  CheckinModel.fromJson(Map<String, dynamic> json) {
    this.checked = json.asBool('checked');
    this.checkinDays = json.asInt('checkinDays');
    this.checkinResList = json.asList<CheckinResList>(
        'checkinResList', (v) => CheckinResList.fromJson(v));
  }

  static CheckinModel toBean(Map<String, dynamic> json) =>
      CheckinModel.fromJson(json);
}

class CheckInGifts {
  String? giftId;
  String? giftImg;
  String? giftName;
  int? giftNum;
  int? type;

  CheckInGifts({
    this.giftId,
    this.giftImg,
    this.giftName,
    this.giftNum,
    this.type,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('giftId', this.giftId)
      ..put('giftImg', this.giftImg)
      ..put('giftName', this.giftName)
      ..put('giftNum', this.giftNum)
      ..put('type', this.type);
  }

  CheckInGifts.fromJson(Map<dynamic, dynamic> json) {
    this.giftId = json.asString('giftId');
    this.giftImg = json.asString('giftImg');
    this.giftName = json.asString('giftName');
    this.giftNum = json.asInt('giftNum');
    this.type = json.asInt('type');
  }
}

class CheckinResList {
  List<CheckInGifts>? checkInGifts;
  bool? checked;
  int? checkinNo;
  int? checkinType;
  String? desc;
  String? id;

  CheckinResList({
    this.checkInGifts,
    this.checked,
    this.checkinNo,
    this.checkinType,
    this.desc,
    this.id,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('checkInGifts', this.checkInGifts?.map((v) => v.toJson()).toList())
      ..put('checked', this.checked)
      ..put('checkinNo', this.checkinNo)
      ..put('checkinType', this.checkinType)
      ..put('desc', this.desc)
      ..put('id', this.id);
  }

  CheckinResList.fromJson(Map<dynamic, dynamic> json) {
    this.checkInGifts = json.asList<CheckInGifts>(
        'checkInGifts', (v) => CheckInGifts.fromJson(v));
    this.checked = json.asBool('checked');
    this.checkinNo = json.asInt('checkinNo');
    this.checkinType = json.asInt('checkinType');
    this.desc = json.asString('desc');
    this.id = json.asString('id');
  }
}
