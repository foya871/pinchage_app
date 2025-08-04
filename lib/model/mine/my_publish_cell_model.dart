import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:pinchage_app/utils/logger.dart';

class MyPublishCellModel {
  List<MyPublishCellModelData>? data;
  String? domain;

  MyPublishCellModel({this.data, this.domain});

  MyPublishCellModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <MyPublishCellModelData>[];
      json['data'].forEach((v) {
        data!.add(new MyPublishCellModelData.fromJson(v));
      });
    }
    domain = json['domain'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['domain'] = this.domain;
    return data;
  }
}

class MyPublishCellModelData {
  final String? acceptFetish;
  final int? age;
  final int? authScore;
  final int? bu;
  final String? bust;
  final bool? certVip;
  final String? cityName;
  final String? createdAt;
  final ExtraItemPrice? extraItemPrice;
  final int? heightNum;
  final bool? indemnity;
  final int? indemnityPrice;
  final String? info;
  final int? lockNum;
  final String? logo;
  final int? meetType;
  final int? meetUserId;
  final String? meetUserType;
  final int? monthPrice;
  final String? nickName;
  final int? nightPrice;
  final int? nurtureStatus;
  final int? price;
  final String? provinceName;
  final List<String>? serviceTags;
  final int? status;
  final TimePrice? timePrice;
  final bool? videoCert;
  MyPublishCellModelData({
    this.acceptFetish,
    this.age,
    this.authScore,
    this.bu,
    this.bust,
    this.certVip,
    this.cityName,
    this.createdAt,
    this.extraItemPrice,
    this.heightNum,
    this.indemnity,
    this.indemnityPrice,
    this.info,
    this.lockNum,
    this.logo,
    this.meetType,
    this.meetUserId,
    this.meetUserType,
    this.monthPrice,
    this.nickName,
    this.nightPrice,
    this.nurtureStatus,
    this.price,
    this.provinceName,
    this.serviceTags,
    this.status,
    this.timePrice,
    this.videoCert,
  });

  MyPublishCellModelData copyWith({
    String? acceptFetish,
    int? age,
    int? authScore,
    int? bu,
    String? bust,
    bool? certVip,
    String? cityName,
    String? createdAt,
    ExtraItemPrice? extraItemPrice,
    int? heightNum,
    bool? indemnity,
    int? indemnityPrice,
    String? info,
    int? lockNum,
    String? logo,
    int? meetType,
    int? meetUserId,
    String? meetUserType,
    int? monthPrice,
    String? nickName,
    int? nightPrice,
    int? nurtureStatus,
    int? price,
    String? provinceName,
    List<String>? serviceTags,
    int? status,
    TimePrice? timePrice,
    bool? videoCert,
  }) {
    return MyPublishCellModelData(
      acceptFetish: acceptFetish ?? this.acceptFetish,
      age: age ?? this.age,
      authScore: authScore ?? this.authScore,
      bu: bu ?? this.bu,
      bust: bust ?? this.bust,
      certVip: certVip ?? this.certVip,
      cityName: cityName ?? this.cityName,
      createdAt: createdAt ?? this.createdAt,
      extraItemPrice: extraItemPrice ?? this.extraItemPrice,
      heightNum: heightNum ?? this.heightNum,
      indemnity: indemnity ?? this.indemnity,
      indemnityPrice: indemnityPrice ?? this.indemnityPrice,
      info: info ?? this.info,
      lockNum: lockNum ?? this.lockNum,
      logo: logo ?? this.logo,
      meetType: meetType ?? this.meetType,
      meetUserId: meetUserId ?? this.meetUserId,
      meetUserType: meetUserType ?? this.meetUserType,
      monthPrice: monthPrice ?? this.monthPrice,
      nickName: nickName ?? this.nickName,
      nightPrice: nightPrice ?? this.nightPrice,
      nurtureStatus: nurtureStatus ?? this.nurtureStatus,
      price: price ?? this.price,
      provinceName: provinceName ?? this.provinceName,
      serviceTags: serviceTags ?? this.serviceTags,
      status: status ?? this.status,
      timePrice: timePrice ?? this.timePrice,
      videoCert: videoCert ?? this.videoCert,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptFetish': acceptFetish,
      'age': age,
      'authScore': authScore,
      'bu': bu,
      'bust': bust,
      'certVip': certVip,
      'cityName': cityName,
      'createdAt': createdAt,
      'extraItemPrice': extraItemPrice?.toMap(),
      'heightNum': heightNum,
      'indemnity': indemnity,
      'indemnityPrice': indemnityPrice,
      'info': info,
      'lockNum': lockNum,
      'logo': logo,
      'meetType': meetType,
      'meetUserId': meetUserId,
      'meetUserType': meetUserType,
      'monthPrice': monthPrice,
      'nickName': nickName,
      'nightPrice': nightPrice,
      'nurtureStatus': nurtureStatus,
      'price': price,
      'provinceName': provinceName,
      'serviceTags': serviceTags,
      'status': status,
      'timePrice': timePrice?.toMap(),
      'videoCert': videoCert,
    };
  }

  factory MyPublishCellModelData.fromMap(Map<String, dynamic> map) {
    try {
      return MyPublishCellModelData(
        acceptFetish:
            map['acceptFetish'] != null ? map['acceptFetish'] as String : null,
        age: map['age'] != null ? map['age'].toInt() as int : null,
        authScore:
            map['authScore'] != null ? map['authScore'].toInt() as int : null,
        bu: map['bu'] != null ? map['bu'].toInt() as int : null,
        bust: map['bust'] != null ? map['bust'] as String : null,
        certVip: map['certVip'] != null ? map['certVip'] as bool : null,
        cityName: map['cityName'] != null ? map['cityName'] as String : null,
        createdAt: map['createdAt'] != null ? map['createdAt'] as String : null,
        extraItemPrice: map['extraItemPrice'] != null
            ? ExtraItemPrice.fromMap(
                map['extraItemPrice'] as Map<String, dynamic>)
            : null,
        heightNum:
            map['heightNum'] != null ? map['heightNum'].toInt() as int : null,
        indemnity: map['indemnity'] != null ? map['indemnity'] as bool : null,
        indemnityPrice: map['indemnityPrice'] != null
            ? map['indemnityPrice'].toInt() as int
            : null,
        info: map['info'] != null ? map['info'] as String : null,
        lockNum: map['lockNum'] != null ? map['lockNum'].toInt() as int : null,
        logo: map['logo'] != null ? map['logo'] as String : null,
        meetType:
            map['meetType'] != null ? map['meetType'].toInt() as int : null,
        meetUserId:
            map['meetUserId'] != null ? map['meetUserId'].toInt() as int : null,
        meetUserType:
            map['meetUserType'] != null ? map['meetUserType'] as String : null,
        monthPrice:
            map['monthPrice'] != null ? map['monthPrice'].toInt() as int : null,
        nickName: map['nickName'] != null ? map['nickName'] as String : null,
        nightPrice:
            map['nightPrice'] != null ? map['nightPrice'].toInt() as int : null,
        nurtureStatus: map['nurtureStatus'] != null
            ? map['nurtureStatus'].toInt() as int
            : null,
        price: map['price'] != null ? map['price'].toInt() as int : null,
        provinceName:
            map['provinceName'] != null ? map['provinceName'] as String : null,
        serviceTags: map['serviceTags'] != null
            ? List<String>.from((map['serviceTags'] as List<dynamic>))
            : null,
        status: map['status'] != null ? map['status'].toInt() as int : null,
        timePrice: map['timePrice'] != null
            ? TimePrice.fromMap(map['timePrice'] as Map<String, dynamic>)
            : null,
        videoCert: map['videoCert'] != null ? map['videoCert'] as bool : null,
      );
    } catch (e) {
      return MyPublishCellModelData();
    }
  }

  String toJson() => json.encode(toMap());

  factory MyPublishCellModelData.fromJson(String source) =>
      MyPublishCellModelData.fromMap(
          json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'MyPublishCellModelData(acceptFetish: $acceptFetish, age: $age, authScore: $authScore, bu: $bu, bust: $bust, certVip: $certVip, cityName: $cityName, createdAt: $createdAt, extraItemPrice: $extraItemPrice, heightNum: $heightNum, indemnity: $indemnity, indemnityPrice: $indemnityPrice, info: $info, lockNum: $lockNum, logo: $logo, meetType: $meetType, meetUserId: $meetUserId, meetUserType: $meetUserType, monthPrice: $monthPrice, nickName: $nickName, nightPrice: $nightPrice, nurtureStatus: $nurtureStatus, price: $price, provinceName: $provinceName, serviceTags: $serviceTags, status: $status, timePrice: $timePrice, videoCert: $videoCert)';
  }

  @override
  bool operator ==(covariant MyPublishCellModelData other) {
    if (identical(this, other)) return true;

    return other.acceptFetish == acceptFetish &&
        other.age == age &&
        other.authScore == authScore &&
        other.bu == bu &&
        other.bust == bust &&
        other.certVip == certVip &&
        other.cityName == cityName &&
        other.createdAt == createdAt &&
        other.extraItemPrice == extraItemPrice &&
        other.heightNum == heightNum &&
        other.indemnity == indemnity &&
        other.indemnityPrice == indemnityPrice &&
        other.info == info &&
        other.lockNum == lockNum &&
        other.logo == logo &&
        other.meetType == meetType &&
        other.meetUserId == meetUserId &&
        other.meetUserType == meetUserType &&
        other.monthPrice == monthPrice &&
        other.nickName == nickName &&
        other.nightPrice == nightPrice &&
        other.nurtureStatus == nurtureStatus &&
        other.price == price &&
        other.provinceName == provinceName &&
        listEquals(other.serviceTags, serviceTags) &&
        other.status == status &&
        other.timePrice == timePrice &&
        other.videoCert == videoCert;
  }

  @override
  int get hashCode {
    return acceptFetish.hashCode ^
        age.hashCode ^
        authScore.hashCode ^
        bu.hashCode ^
        bust.hashCode ^
        certVip.hashCode ^
        cityName.hashCode ^
        createdAt.hashCode ^
        extraItemPrice.hashCode ^
        heightNum.hashCode ^
        indemnity.hashCode ^
        indemnityPrice.hashCode ^
        info.hashCode ^
        lockNum.hashCode ^
        logo.hashCode ^
        meetType.hashCode ^
        meetUserId.hashCode ^
        meetUserType.hashCode ^
        monthPrice.hashCode ^
        nickName.hashCode ^
        nightPrice.hashCode ^
        nurtureStatus.hashCode ^
        price.hashCode ^
        provinceName.hashCode ^
        serviceTags.hashCode ^
        status.hashCode ^
        timePrice.hashCode ^
        videoCert.hashCode;
  }
}

class ExtraItemPrice {
  final int? additionalProp1;
  final int? additionalProp2;
  final int? additionalProp3;
  ExtraItemPrice({
    this.additionalProp1,
    this.additionalProp2,
    this.additionalProp3,
  });

  ExtraItemPrice copyWith({
    int? additionalProp1,
    int? additionalProp2,
    int? additionalProp3,
  }) {
    return ExtraItemPrice(
      additionalProp1: additionalProp1 ?? this.additionalProp1,
      additionalProp2: additionalProp2 ?? this.additionalProp2,
      additionalProp3: additionalProp3 ?? this.additionalProp3,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProp1': additionalProp1,
      'additionalProp2': additionalProp2,
      'additionalProp3': additionalProp3,
    };
  }

  factory ExtraItemPrice.fromMap(Map<String, dynamic> map) {
    return ExtraItemPrice(
      additionalProp1: map['additionalProp1'] != null
          ? map['additionalProp1'].toInt() as int
          : null,
      additionalProp2: map['additionalProp2'] != null
          ? map['additionalProp2'].toInt() as int
          : null,
      additionalProp3: map['additionalProp3'] != null
          ? map['additionalProp3'].toInt() as int
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ExtraItemPrice.fromJson(String source) =>
      ExtraItemPrice.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'ExtraItemPrice(additionalProp1: $additionalProp1, additionalProp2: $additionalProp2, additionalProp3: $additionalProp3)';

  @override
  bool operator ==(covariant ExtraItemPrice other) {
    if (identical(this, other)) return true;

    return other.additionalProp1 == additionalProp1 &&
        other.additionalProp2 == additionalProp2 &&
        other.additionalProp3 == additionalProp3;
  }

  @override
  int get hashCode =>
      additionalProp1.hashCode ^
      additionalProp2.hashCode ^
      additionalProp3.hashCode;
}

class TimePrice {
  final int? additionalProp1;
  final int? additionalProp2;
  final int? additionalProp3;
  TimePrice({
    this.additionalProp1,
    this.additionalProp2,
    this.additionalProp3,
  });

  TimePrice copyWith({
    int? additionalProp1,
    int? additionalProp2,
    int? additionalProp3,
  }) {
    return TimePrice(
      additionalProp1: additionalProp1 ?? this.additionalProp1,
      additionalProp2: additionalProp2 ?? this.additionalProp2,
      additionalProp3: additionalProp3 ?? this.additionalProp3,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProp1': additionalProp1,
      'additionalProp2': additionalProp2,
      'additionalProp3': additionalProp3,
    };
  }

  factory TimePrice.fromMap(Map<String, dynamic> map) {
    return TimePrice(
      additionalProp1: map['additionalProp1'] != null
          ? map['additionalProp1'].toInt() as int
          : null,
      additionalProp2: map['additionalProp2'] != null
          ? map['additionalProp2'].toInt() as int
          : null,
      additionalProp3: map['additionalProp3'] != null
          ? map['additionalProp3'].toInt() as int
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory TimePrice.fromJson(String source) =>
      TimePrice.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'TimePrice(additionalProp1: $additionalProp1, additionalProp2: $additionalProp2, additionalProp3: $additionalProp3)';

  @override
  bool operator ==(covariant TimePrice other) {
    if (identical(this, other)) return true;

    return other.additionalProp1 == additionalProp1 &&
        other.additionalProp2 == additionalProp2 &&
        other.additionalProp3 == additionalProp3;
  }

  @override
  int get hashCode =>
      additionalProp1.hashCode ^
      additionalProp2.hashCode ^
      additionalProp3.hashCode;
}

class Video {
  String? id;
  String? title;
  Null? resourceTitle;
  String? videoUrl;
  String? coverImg;
  int? playTime;
  int? height;
  int? width;
  Null? authKey;

  Video(
      {this.id,
      this.title,
      this.resourceTitle,
      this.videoUrl,
      this.coverImg,
      this.playTime,
      this.height,
      this.width,
      this.authKey});

  Video.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    resourceTitle = json['resourceTitle'];
    videoUrl = json['videoUrl'];
    coverImg = json['coverImg'];
    playTime = json['playTime'];
    height = json['height'];
    width = json['width'];
    authKey = json['authKey'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['resourceTitle'] = this.resourceTitle;
    data['videoUrl'] = this.videoUrl;
    data['coverImg'] = this.coverImg;
    data['playTime'] = this.playTime;
    data['height'] = this.height;
    data['width'] = this.width;
    data['authKey'] = this.authKey;
    return data;
  }
}

class Topic {
  String? id;
  String? name;

  Topic({this.id, this.name});

  Topic.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    return data;
  }
}
