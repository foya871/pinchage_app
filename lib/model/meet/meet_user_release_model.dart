import 'dart:convert';

import 'package:flutter/foundation.dart';

class MeetUserReleaseModel {
  String? address;
  int? age;
  List<BgImg>? bgImgs;
  String? bust;
  CertVideo? certVideo;
  String? cityName;
  List<String>? consumeForm;
  String? contactDtl;
  ExtraItemPrice? extraItemPrice;
  int? heightNum;
  String? info;
  List<String>? jobTitle;
  String? meetUserType;
  String? nickName;
  int? nightPrice;
  int? price;
  String? provinceName;
  List<String>? serviceTags;
  String? serviceTime;
  bool? showFace;
  int? type;
  int? unlockGold;

  MeetUserReleaseModel({
    this.address,
    this.age,
    this.bgImgs,
    this.bust,
    this.certVideo,
    this.cityName,
    this.consumeForm,
    this.contactDtl,
    this.extraItemPrice,
    this.heightNum,
    this.info,
    this.jobTitle,
    this.meetUserType,
    this.nickName,
    this.nightPrice,
    this.price,
    this.provinceName,
    this.serviceTags,
    this.serviceTime,
    this.showFace,
    this.type,
    this.unlockGold,
  });

  MeetUserReleaseModel copyWith({
    String? address,
    int? age,
    List<BgImg>? bgImgs,
    String? bust,
    CertVideo? certVideo,
    String? cityName,
    List<String>? consumeForm,
    String? contactDtl,
    ExtraItemPrice? extraItemPrice,
    int? heightNum,
    String? info,
    List<String>? jobTitle,
    String? meetUserType,
    String? nickName,
    int? nightPrice,
    int? price,
    String? provinceName,
    List<String>? serviceTags,
    String? serviceTime,
    bool? showFace,
    TimePrice? timePrice,
    List<TimePrice>? timePriceRange,
    int? type,
    int? unlockGold,
  }) {
    return MeetUserReleaseModel(
      address: address ?? this.address,
      age: age ?? this.age,
      bgImgs: bgImgs ?? this.bgImgs,
      bust: bust ?? this.bust,
      certVideo: certVideo ?? this.certVideo,
      cityName: cityName ?? this.cityName,
      consumeForm: consumeForm ?? this.consumeForm,
      contactDtl: contactDtl ?? this.contactDtl,
      extraItemPrice: extraItemPrice ?? this.extraItemPrice,
      heightNum: heightNum ?? this.heightNum,
      info: info ?? this.info,
      jobTitle: jobTitle ?? this.jobTitle,
      meetUserType: meetUserType ?? this.meetUserType,
      nickName: nickName ?? this.nickName,
      nightPrice: nightPrice ?? this.nightPrice,
      price: price ?? this.price,
      provinceName: provinceName ?? this.provinceName,
      serviceTags: serviceTags ?? this.serviceTags,
      serviceTime: serviceTime ?? this.serviceTime,
      showFace: showFace ?? this.showFace,
      type: type ?? this.type,
      unlockGold: unlockGold ?? this.unlockGold,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'age': age,
      'bgImgs': bgImgs?.map((x) => x.toMap()).toList(),
      'bust': bust,
      'certVideo': certVideo?.toMap(),
      'cityName': cityName,
      'consumeForm': consumeForm,
      'contactDtl': contactDtl,
      'extraItemPrice': extraItemPrice?.toMap(),
      'heightNum': heightNum,
      'info': info,
      'jobTitle': jobTitle,
      'meetUserType': meetUserType,
      'nickName': nickName,
      'nightPrice': nightPrice,
      'price': price,
      'provinceName': provinceName,
      'serviceTags': serviceTags,
      'serviceTime': serviceTime,
      'showFace': showFace,
      'type': type,
      'unlockGold': unlockGold,
    };
  }

  factory MeetUserReleaseModel.fromMap(Map<String, dynamic> map) {
    return MeetUserReleaseModel(
      address: map['address'] as String?,
      age: map['age']?.toInt(),
      bgImgs: map['bgImgs'] != null
          ? List<BgImg>.from(
              (map['bgImgs'] as List).map<BgImg?>(
                (x) => BgImg.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
      bust: map['bust'] as String?,
      certVideo: map['certVideo'] != null
          ? CertVideo.fromMap(map['certVideo'] as Map<String, dynamic>)
          : null,
      cityName: map['cityName'] as String?,
      consumeForm: map['consumeForm'] != null
          ? List<String>.from((map['consumeForm'] as List))
          : null,
      contactDtl: map['contactDtl'] as String?,
      extraItemPrice: map['extraItemPrice'] != null
          ? ExtraItemPrice.fromMap(
              map['extraItemPrice'] as Map<String, dynamic>)
          : null,
      heightNum: map['heightNum']?.toInt(),
      info: map['info'] as String?,
      jobTitle: map['jobTitle'] != null
          ? List<String>.from((map['jobTitle'] as List))
          : null,
      meetUserType: map['meetUserType'] as String?,
      nickName: map['nickName'] as String?,
      nightPrice: map['nightPrice']?.toInt(),
      price: map['price']?.toInt(),
      provinceName: map['provinceName'] as String?,
      serviceTags: map['serviceTags'] != null
          ? List<String>.from((map['serviceTags'] as List))
          : null,
      serviceTime: map['serviceTime'] as String?,
      showFace: map['showFace'] as bool?,
      type: map['type']?.toInt(),
      unlockGold: map['unlockGold']?.toInt(),
    );
  }

  String toJson() => json.encode(toMap());

  factory MeetUserReleaseModel.fromJson(String source) =>
      MeetUserReleaseModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'MeetUserReleaseModel(address: $address, age: $age, bgImgs: $bgImgs, bust: $bust, certVideo: $certVideo, cityName: $cityName, consumeForm: $consumeForm, contactDtl: $contactDtl, extraItemPrice: $extraItemPrice, heightNum: $heightNum, info: $info, jobTitle: $jobTitle, meetUserType: $meetUserType, nickName: $nickName, nightPrice: $nightPrice, price: $price, provinceName: $provinceName, serviceTags: $serviceTags, serviceTime: $serviceTime, showFace: $showFace, type: $type, unlockGold:$unlockGold)';
  }

  @override
  bool operator ==(covariant MeetUserReleaseModel other) {
    if (identical(this, other)) return true;

    return other.address == address &&
        other.age == age &&
        listEquals(other.bgImgs, bgImgs) &&
        other.bust == bust &&
        other.certVideo == certVideo &&
        other.cityName == cityName &&
        listEquals(other.consumeForm, consumeForm) &&
        other.contactDtl == contactDtl &&
        other.extraItemPrice == extraItemPrice &&
        other.heightNum == heightNum &&
        other.info == info &&
        listEquals(other.jobTitle, jobTitle) &&
        other.meetUserType == meetUserType &&
        other.nickName == nickName &&
        other.nightPrice == nightPrice &&
        other.price == price &&
        other.provinceName == provinceName &&
        listEquals(other.serviceTags, serviceTags) &&
        other.serviceTime == serviceTime &&
        other.showFace == showFace &&
        other.type == type &&
        other.unlockGold == unlockGold;
  }

  @override
  int get hashCode {
    return address.hashCode ^
        age.hashCode ^
        bgImgs.hashCode ^
        bust.hashCode ^
        certVideo.hashCode ^
        cityName.hashCode ^
        consumeForm.hashCode ^
        contactDtl.hashCode ^
        extraItemPrice.hashCode ^
        heightNum.hashCode ^
        info.hashCode ^
        jobTitle.hashCode ^
        meetUserType.hashCode ^
        nickName.hashCode ^
        nightPrice.hashCode ^
        price.hashCode ^
        provinceName.hashCode ^
        serviceTags.hashCode ^
        serviceTime.hashCode ^
        showFace.hashCode ^
        type.hashCode ^
        unlockGold.hashCode;
  }
}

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

  BgImg copyWith({
    String? authKey,
    String? coverImg,
    String? downloadUrl,
    String? id,
    int? playTime,
    int? size,
    int? type,
    String? url,
  }) {
    return BgImg(
      authKey: authKey ?? this.authKey,
      coverImg: coverImg ?? this.coverImg,
      downloadUrl: downloadUrl ?? this.downloadUrl,
      id: id ?? this.id,
      playTime: playTime ?? this.playTime,
      size: size ?? this.size,
      type: type ?? this.type,
      url: url ?? this.url,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authKey': authKey,
      'coverImg': coverImg,
      'downloadUrl': downloadUrl,
      'id': id,
      'playTime': playTime,
      'size': size,
      'type': type,
      'url': url,
    };
  }

  factory BgImg.fromMap(Map<String, dynamic> map) {
    return BgImg(
      authKey: map['authKey'] as String?,
      coverImg: map['coverImg'] as String?,
      downloadUrl: map['downloadUrl'] as String?,
      id: map['id'] as String?,
      playTime: map['playTime']?.toInt(),
      size: map['size']?.toInt(),
      type: map['type']?.toInt(),
      url: map['url'] as String?,
    );
  }

  String toJson() => json.encode(toMap());

  factory BgImg.fromJson(String source) =>
      BgImg.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'BgImg(authKey: $authKey, coverImg: $coverImg, downloadUrl: $downloadUrl, id: $id, playTime: $playTime, size: $size, type: $type, url: $url)';
  }

  @override
  bool operator ==(covariant BgImg other) {
    if (identical(this, other)) return true;

    return other.authKey == authKey &&
        other.coverImg == coverImg &&
        other.downloadUrl == downloadUrl &&
        other.id == id &&
        other.playTime == playTime &&
        other.size == size &&
        other.type == type &&
        other.url == url;
  }

  @override
  int get hashCode {
    return authKey.hashCode ^
        coverImg.hashCode ^
        downloadUrl.hashCode ^
        id.hashCode ^
        playTime.hashCode ^
        size.hashCode ^
        type.hashCode ^
        url.hashCode;
  }
}

class CertVideo {
  String? authKey;
  String? coverImg;
  String? downloadUrl;
  String? id;
  int? playTime;
  int? size;
  int? type;
  String? url;
  CertVideo({
    this.authKey,
    this.coverImg,
    this.downloadUrl,
    this.id,
    this.playTime,
    this.size,
    this.type,
    this.url,
  });

  CertVideo copyWith({
    String? authKey,
    String? coverImg,
    String? downloadUrl,
    String? id,
    int? playTime,
    int? size,
    int? type,
    String? url,
  }) {
    return CertVideo(
      authKey: authKey ?? this.authKey,
      coverImg: coverImg ?? this.coverImg,
      downloadUrl: downloadUrl ?? this.downloadUrl,
      id: id ?? this.id,
      playTime: playTime ?? this.playTime,
      size: size ?? this.size,
      type: type ?? this.type,
      url: url ?? this.url,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authKey': authKey,
      'coverImg': coverImg,
      'downloadUrl': downloadUrl,
      'id': id,
      'playTime': playTime,
      'size': size,
      'type': type,
      'url': url,
    };
  }

  factory CertVideo.fromMap(Map<String, dynamic> map) {
    return CertVideo(
      authKey: map['authKey'] as String?,
      coverImg: map['coverImg'] as String?,
      downloadUrl: map['downloadUrl'] as String?,
      id: map['id'] as String?,
      playTime: map['playTime']?.toInt(),
      size: map['size']?.toInt(),
      type: map['type']?.toInt(),
      url: map['url'] as String?,
    );
  }

  String toJson() => json.encode(toMap());

  factory CertVideo.fromJson(String source) =>
      CertVideo.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'CertVideo(authKey: $authKey, coverImg: $coverImg, downloadUrl: $downloadUrl, id: $id, playTime: $playTime, size: $size, type: $type, url: $url)';
  }

  @override
  bool operator ==(covariant CertVideo other) {
    if (identical(this, other)) return true;

    return other.authKey == authKey &&
        other.coverImg == coverImg &&
        other.downloadUrl == downloadUrl &&
        other.id == id &&
        other.playTime == playTime &&
        other.size == size &&
        other.type == type &&
        other.url == url;
  }

  @override
  int get hashCode {
    return authKey.hashCode ^
        coverImg.hashCode ^
        downloadUrl.hashCode ^
        id.hashCode ^
        playTime.hashCode ^
        size.hashCode ^
        type.hashCode ^
        url.hashCode;
  }
}

class ExtraItemPrice {
  int? additionalProp1;
  int? additionalProp2;
  int? additionalProp3;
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
      additionalProp1: map['additionalProp1']?.toInt(),
      additionalProp2: map['additionalProp2']?.toInt(),
      additionalProp3: map['additionalProp3']?.toInt(),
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
  int? additionalProp1;
  int? additionalProp2;
  int? additionalProp3;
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
      additionalProp1: map['additionalProp1']?.toInt(),
      additionalProp2: map['additionalProp2']?.toInt(),
      additionalProp3: map['additionalProp3']?.toInt(),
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
