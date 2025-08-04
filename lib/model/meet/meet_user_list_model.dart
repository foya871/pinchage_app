import 'dart:convert';

import 'package:flutter/foundation.dart';

class MeetUserListModel {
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

  MeetUserListModel({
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

  MeetUserListModel copyWith({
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
    return MeetUserListModel(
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

  factory MeetUserListModel.fromMap(Map<String, dynamic> map) {
    return MeetUserListModel(
      acceptFetish: map['acceptFetish'] as String?,
      age: map['age']?.toInt() as int?,
      authScore: map['authScore']?.toInt() as int?,
      bu: map['bu']?.toInt() as int?,
      bust: map['bust'] as String?,
      certVip: map['certVip'] as bool?,
      cityName: map['cityName'] as String?,
      createdAt: map['createdAt'] as String?,
      extraItemPrice: map['extraItemPrice'] != null
          ? ExtraItemPrice.fromMap(
              map['extraItemPrice'] as Map<String, dynamic>)
          : null,
      heightNum: map['heightNum']?.toInt() as int?,
      indemnity: map['indemnity'] as bool?,
      indemnityPrice: map['indemnityPrice']?.toInt() as int?,
      info: map['info'] as String?,
      lockNum: map['lockNum']?.toInt() as int?,
      logo: map['logo'] as String?,
      meetType: map['meetType']?.toInt() as int?,
      meetUserId: map['meetUserId']?.toInt() as int?,
      meetUserType: map['meetUserType'] as String?,
      monthPrice: map['monthPrice']?.toInt() as int?,
      nickName: map['nickName'] as String?,
      nightPrice: map['nightPrice']?.toInt() as int?,
      nurtureStatus: map['nurtureStatus']?.toInt() as int?,
      price: map['price']?.toInt() as int?,
      provinceName: map['provinceName'] as String?,
      serviceTags: map['serviceTags'] != null
          ? List<String>.from(map['serviceTags'] as List)
          : null,
      status: map['status']?.toInt() as int?,
      timePrice: map['timePrice'] != null
          ? TimePrice.fromMap(map['timePrice'] as Map<String, dynamic>)
          : null,
      videoCert: map['videoCert'] as bool?,
    );
  }

  String toJson() => json.encode(toMap());

  factory MeetUserListModel.fromJson(String source) =>
      MeetUserListModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'MeetUserListModel(acceptFetish: $acceptFetish, age: $age, authScore: $authScore, bu: $bu, bust: $bust, certVip: $certVip, cityName: $cityName, createdAt: $createdAt, extraItemPrice: $extraItemPrice, heightNum: $heightNum, indemnity: $indemnity, indemnityPrice: $indemnityPrice, info: $info, lockNum: $lockNum, logo: $logo, meetType: $meetType, meetUserId: $meetUserId, meetUserType: $meetUserType, monthPrice: $monthPrice, nickName: $nickName, nightPrice: $nightPrice, nurtureStatus: $nurtureStatus, price: $price, provinceName: $provinceName, serviceTags: $serviceTags, status: $status, timePrice: $timePrice, videoCert: $videoCert)';
  }

  @override
  bool operator ==(covariant MeetUserListModel other) {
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
      additionalProp1: map['additionalProp1']?.toInt() as int?,
      additionalProp2: map['additionalProp2']?.toInt() as int?,
      additionalProp3: map['additionalProp3']?.toInt() as int?,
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
      additionalProp1: map['additionalProp1']?.toInt() as int?,
      additionalProp2: map['additionalProp2']?.toInt() as int?,
      additionalProp3: map['additionalProp3']?.toInt() as int?,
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
