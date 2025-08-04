import 'package:json2dart_safe/json2dart.dart';

import 'bg_img.dart';
import 'cert_video.dart';
import 'release_user.dart';

class MeetUserDetailModel {
  String? acceptFetish;
  String? address;
  int? age;
  int? authScore;
  List<BgImg>? bgImgs;
  int? bu;
  String? bust;
  CertVideo? certVideo;
  String? cityName;
  String? cohabit;
  List<String>? consumeForm;
  String? contactDtl;
  DateTime? createdAt;
  String? education;
  int? evalTimes;
  Map<String, int>? extraItemPrice;
  bool? favorites;
  int? freeNum;
  int? heightNum;
  String? info;
  int? lockNum;
  String? logo;
  String? maritalStatus;
  int? meetUserId;
  String? meetUserType;
  String? monologue;
  int? monthPrice;
  String? nickName;
  int? nightPrice;
  List<String>? occupation;
  String? personalityType;
  int? price;
  String? provinceName;
  ReleaseUser? releaseUser;
  int? releaseUserType;
  List<String>? serviceTags;
  String? serviceTime;
  String? timeLimit;
  Map<String, int>? timePrice;
  int? type;
  bool? unlock;
  int? unlockGold;
  String? workingCondition;
  bool? showFace;

  MeetUserDetailModel({
    this.acceptFetish,
    this.address,
    this.age,
    this.authScore,
    this.bgImgs,
    this.bu,
    this.bust,
    this.certVideo,
    this.cityName,
    this.cohabit,
    this.consumeForm,
    this.contactDtl,
    this.createdAt,
    this.education,
    this.evalTimes,
    this.extraItemPrice,
    this.favorites,
    this.freeNum,
    this.heightNum,
    this.info,
    this.lockNum,
    this.logo,
    this.maritalStatus,
    this.meetUserId,
    this.meetUserType,
    this.monologue,
    this.monthPrice,
    this.nickName,
    this.nightPrice,
    this.occupation,
    this.personalityType,
    this.price,
    this.provinceName,
    this.releaseUser,
    this.releaseUserType,
    this.serviceTags,
    this.serviceTime,
    this.timeLimit,
    this.timePrice,
    this.type,
    this.unlock,
    this.unlockGold,
    this.workingCondition,
    this.showFace,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('acceptFetish', this.acceptFetish)
      ..put('address', this.address)
      ..put('age', this.age)
      ..put('authScore', this.authScore)
      ..put('bgImgs', this.bgImgs?.map((e) => e.toJson()).toList())
      ..put('bu', this.bu)
      ..put('bust', this.bust)
      ..put('certVideo', this.certVideo?.toJson())
      ..put('cityName', this.cityName)
      ..put('cohabit', this.cohabit)
      ..put('consumeForm', this.consumeForm)
      ..put('contactDtl', this.contactDtl)
      ..put('createdAt', this.createdAt?.toIso8601String())
      ..put('education', this.education)
      ..put('evalTimes', this.evalTimes)
      ..put('extraItemPrice', this.extraItemPrice)
      ..put('favorites', this.favorites)
      ..put('freeNum', this.freeNum)
      ..put('heightNum', this.heightNum)
      ..put('info', this.info)
      ..put('lockNum', this.lockNum)
      ..put('logo', this.logo)
      ..put('maritalStatus', this.maritalStatus)
      ..put('meetUserId', this.meetUserId)
      ..put('meetUserType', this.meetUserType)
      ..put('monologue', this.monologue)
      ..put('monthPrice', this.monthPrice)
      ..put('nickName', this.nickName)
      ..put('nightPrice', this.nightPrice)
      ..put('occupation', this.occupation)
      ..put('personalityType', this.personalityType)
      ..put('price', this.price)
      ..put('provinceName', this.provinceName)
      ..put('releaseUser', this.releaseUser?.toJson())
      ..put('releaseUserType', this.releaseUserType)
      ..put('serviceTags', this.serviceTags)
      ..put('serviceTime', this.serviceTime)
      ..put('timeLimit', this.timeLimit)
      ..put('timePrice', this.timePrice)
      ..put('type', this.type)
      ..put('unlock', this.unlock)
      ..put('unlockGold', this.unlockGold)
      ..put('workingCondition', this.workingCondition)
      ..put('showFace', this.showFace);
  }

  MeetUserDetailModel.fromJson(Map<String, dynamic> json) {
    this.acceptFetish = json.asString('acceptFetish');
    this.address = json.asString('address');
    this.age = json.asInt('age');
    this.authScore = json.asInt('authScore');
    this.bgImgs = json['bgImgs'] != null
        ? (json['bgImgs'] as List)
            .map((e) => BgImg.fromJson(e as Map<String, dynamic>))
            .toList()
        : null;
    this.bu = json.asInt('bu');
    this.bust = json.asString('bust');
    this.certVideo = json['certVideo'] != null
        ? CertVideo.fromJson(json['certVideo'] as Map<String, dynamic>)
        : null;
    this.cityName = json.asString('cityName');
    this.cohabit = json.asString('cohabit');
    this.consumeForm = json.asList<String>('consumeForm');
    this.contactDtl = json.asString('contactDtl');
    this.createdAt = json['createdAt'] != null
        ? DateTime.parse(json['createdAt'] as String)
        : null;
    this.education = json.asString('education');
    this.evalTimes = json.asInt('evalTimes');
    this.extraItemPrice = json['extraItemPrice'] != null
        ? Map<String, int>.from(json['extraItemPrice'] as Map)
        : null;
    this.favorites = json.asBool('favorites');
    this.freeNum = json.asInt('freeNum');
    this.heightNum = json.asInt('heightNum');
    this.info = json.asString('info');
    this.lockNum = json.asInt('lockNum');
    this.logo = json.asString('logo');
    this.maritalStatus = json.asString('maritalStatus');
    this.meetUserId = json.asInt('meetUserId');
    this.meetUserType = json.asString('meetUserType');
    this.monologue = json.asString('monologue');
    this.monthPrice = json.asInt('monthPrice');
    this.nickName = json.asString('nickName');
    this.nightPrice = json.asInt('nightPrice');
    this.occupation = json.asList<String>('occupation');
    this.personalityType = json.asString('personalityType');
    this.price = json.asInt('price');
    this.provinceName = json.asString('provinceName');
    this.releaseUser = json['releaseUser'] != null
        ? ReleaseUser.fromJson(json['releaseUser'] as Map<String, dynamic>)
        : null;
    this.releaseUserType = json.asInt('releaseUserType');
    this.serviceTags = json.asList<String>('serviceTags');
    this.serviceTime = json.asString('serviceTime');
    this.timeLimit = json.asString('timeLimit');
    this.timePrice = json['timePrice'] != null
        ? Map<String, int>.from(json['timePrice'] as Map)
        : null;
    this.type = json.asInt('type');
    this.unlock = json.asBool('unlock');
    this.unlockGold = json.asInt('unlockGold');
    this.workingCondition = json.asString('workingCondition');
    this.showFace = json.asBool('showFace');
  }

  static MeetUserDetailModel toBean(Map<String, dynamic> json) =>
      MeetUserDetailModel.fromJson(json);

  MeetUserDetailModel copyWith({
    String? acceptFetish,
    String? address,
    int? age,
    int? authScore,
    List<BgImg>? bgImgs,
    int? bu,
    String? bust,
    CertVideo? certVideo,
    String? cityName,
    String? cohabit,
    List<String>? consumeForm,
    String? contactDtl,
    DateTime? createdAt,
    String? education,
    int? evalTimes,
    Map<String, int>? extraItemPrice,
    bool? favorites,
    int? freeNum,
    int? heightNum,
    String? info,
    int? lockNum,
    String? logo,
    String? maritalStatus,
    int? meetUserId,
    String? meetUserType,
    String? monologue,
    int? monthPrice,
    String? nickName,
    int? nightPrice,
    List<String>? occupation,
    String? personalityType,
    int? price,
    String? provinceName,
    ReleaseUser? releaseUser,
    int? releaseUserType,
    List<String>? serviceTags,
    String? serviceTime,
    String? timeLimit,
    Map<String, int>? timePrice,
    int? type,
    bool? unlock,
    int? unlockGold,
    String? workingCondition,
    bool? showFace,
  }) {
    return MeetUserDetailModel(
      acceptFetish: acceptFetish ?? this.acceptFetish,
      address: address ?? this.address,
      age: age ?? this.age,
      authScore: authScore ?? this.authScore,
      bgImgs: bgImgs ?? this.bgImgs,
      bu: bu ?? this.bu,
      bust: bust ?? this.bust,
      certVideo: certVideo ?? this.certVideo,
      cityName: cityName ?? this.cityName,
      cohabit: cohabit ?? this.cohabit,
      consumeForm: consumeForm ?? this.consumeForm,
      contactDtl: contactDtl ?? this.contactDtl,
      createdAt: createdAt ?? this.createdAt,
      education: education ?? this.education,
      evalTimes: evalTimes ?? this.evalTimes,
      extraItemPrice: extraItemPrice ?? this.extraItemPrice,
      favorites: favorites ?? this.favorites,
      freeNum: freeNum ?? this.freeNum,
      heightNum: heightNum ?? this.heightNum,
      info: info ?? this.info,
      lockNum: lockNum ?? this.lockNum,
      logo: logo ?? this.logo,
      maritalStatus: maritalStatus ?? this.maritalStatus,
      meetUserId: meetUserId ?? this.meetUserId,
      meetUserType: meetUserType ?? this.meetUserType,
      monologue: monologue ?? this.monologue,
      monthPrice: monthPrice ?? this.monthPrice,
      nickName: nickName ?? this.nickName,
      nightPrice: nightPrice ?? this.nightPrice,
      occupation: occupation ?? this.occupation,
      personalityType: personalityType ?? this.personalityType,
      price: price ?? this.price,
      provinceName: provinceName ?? this.provinceName,
      releaseUser: releaseUser ?? this.releaseUser,
      releaseUserType: releaseUserType ?? this.releaseUserType,
      serviceTags: serviceTags ?? this.serviceTags,
      serviceTime: serviceTime ?? this.serviceTime,
      timeLimit: timeLimit ?? this.timeLimit,
      timePrice: timePrice ?? this.timePrice,
      type: type ?? this.type,
      unlock: unlock ?? this.unlock,
      unlockGold: unlockGold ?? this.unlockGold,
      workingCondition: workingCondition ?? this.workingCondition,
      showFace: showFace ?? this.showFace,
    );
  }
}
