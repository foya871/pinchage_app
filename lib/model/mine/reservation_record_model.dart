import 'dart:convert';
import 'package:get/get.dart';

class ReservationRecordModel {
  final RxString? appointmentTime;
  final int? buyerId;
  final String? buyerNickName;
  final bool? complaint;
  final String? endAt;
  final bool? feedback;
  final String? meetNickName;
  final int? meetType;
  final int? meetUserId;
  final String? meetUserLogo;
  final String? mobile;
  final int? monthPrice;
  final int? nightPrice;
  final RxString? orderRemarkInfo;
  final int? price;
  final String? qq;
  final String? releaseNickName;
  final int? releaseUserId;
  final int? releaseUserType;
  final RxString? serviceType;
  final RxInt? status;
  final Map<String, int>? extraItemPrice;
  final Map<String, int>? timePrice;
  final String? tradeNo;
  final int? type;
  final int? unlockGold;
  final String? wx;
  final String? autoAt;

  ReservationRecordModel({
    String? appointmentTime,
    this.buyerId,
    this.buyerNickName,
    this.complaint,
    this.endAt,
    this.extraItemPrice,
    this.feedback,
    this.meetNickName,
    this.meetType,
    this.meetUserId,
    this.meetUserLogo,
    this.mobile,
    this.monthPrice,
    this.nightPrice,
    String? orderRemarkInfo,
    this.price,
    this.qq,
    this.releaseNickName,
    this.releaseUserId,
    this.releaseUserType,
    String? serviceType,
    int? status,
    this.timePrice,
    this.tradeNo,
    this.type,
    this.unlockGold,
    this.wx,
    this.autoAt,
  })  : appointmentTime = appointmentTime?.obs ?? ''.obs,
        orderRemarkInfo = orderRemarkInfo?.obs ?? ''.obs,
        serviceType = serviceType?.obs ?? ''.obs,
        status = status?.obs ?? 0.obs;

  ReservationRecordModel copyWith({
    String? appointmentTime,
    int? buyerId,
    String? buyerNickName,
    bool? complaint,
    String? endAt,
    bool? feedback,
    String? meetNickName,
    int? meetType,
    int? meetUserId,
    String? meetUserLogo,
    String? mobile,
    int? monthPrice,
    int? nightPrice,
    String? orderRemarkInfo,
    int? price,
    String? qq,
    String? releaseNickName,
    int? releaseUserId,
    int? releaseUserType,
    String? serviceType,
    int? status,
    Map<String, int>? extraItemPrice,
    Map<String, int>? timePrice,
    String? tradeNo,
    int? type,
    int? unlockGold,
    String? wx,
    String? autoAt,
  }) {
    return ReservationRecordModel(
      appointmentTime: appointmentTime ?? this.appointmentTime?.value,
      buyerId: buyerId ?? this.buyerId,
      buyerNickName: buyerNickName ?? this.buyerNickName,
      complaint: complaint ?? this.complaint,
      endAt: endAt ?? this.endAt,
      feedback: feedback ?? this.feedback,
      meetNickName: meetNickName ?? this.meetNickName,
      meetType: meetType ?? this.meetType,
      meetUserId: meetUserId ?? this.meetUserId,
      meetUserLogo: meetUserLogo ?? this.meetUserLogo,
      mobile: mobile ?? this.mobile,
      monthPrice: monthPrice ?? this.monthPrice,
      nightPrice: nightPrice ?? this.nightPrice,
      orderRemarkInfo: orderRemarkInfo ?? this.orderRemarkInfo?.value,
      price: price ?? this.price,
      qq: qq ?? this.qq,
      releaseNickName: releaseNickName ?? this.releaseNickName,
      releaseUserId: releaseUserId ?? this.releaseUserId,
      releaseUserType: releaseUserType ?? this.releaseUserType,
      serviceType: serviceType ?? this.serviceType?.value,
      status: status ?? this.status?.value,
      extraItemPrice: extraItemPrice ?? this.extraItemPrice,
      timePrice: timePrice ?? this.timePrice,
      tradeNo: tradeNo ?? this.tradeNo,
      type: type ?? this.type,
      unlockGold: unlockGold ?? this.unlockGold,
      wx: wx ?? this.wx,
      autoAt: autoAt ?? this.autoAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appointmentTime': appointmentTime?.value,
      'buyerId': buyerId,
      'buyerNickName': buyerNickName,
      'complaint': complaint,
      'endAt': endAt,
      'feedback': feedback,
      'meetNickName': meetNickName,
      'meetType': meetType,
      'meetUserId': meetUserId,
      'meetUserLogo': meetUserLogo,
      'mobile': mobile,
      'monthPrice': monthPrice,
      'nightPrice': nightPrice,
      'orderRemarkInfo': orderRemarkInfo?.value,
      'price': price,
      'qq': qq,
      'releaseNickName': releaseNickName,
      'releaseUserId': releaseUserId,
      'releaseUserType': releaseUserType,
      'serviceType': serviceType?.value,
      'status': status?.value,
      'extraItemPrice': extraItemPrice,
      'timePrice': timePrice,
      'tradeNo': tradeNo,
      'type': type,
      'unlockGold': unlockGold,
      'wx': wx,
      'autoAt': autoAt,
    };
  }

  factory ReservationRecordModel.fromMap(Map<String, dynamic> map) {
    return ReservationRecordModel(
      appointmentTime: map['appointmentTime'] != null
          ? map['appointmentTime'] as String
          : null,
      buyerId: map['buyerId'] != null ? map['buyerId'].toInt() as int : null,
      buyerNickName:
          map['buyerNickName'] != null ? map['buyerNickName'] as String : null,
      complaint: map['complaint'] != null ? map['complaint'] as bool : null,
      endAt: map['endAt'] != null ? map['endAt'] as String : null,
      feedback: map['feedback'] != null ? map['feedback'] as bool : null,
      meetNickName:
          map['meetNickName'] != null ? map['meetNickName'] as String : null,
      meetType: map['meetType'] != null ? map['meetType'].toInt() as int : null,
      meetUserId:
          map['meetUserId'] != null ? map['meetUserId'].toInt() as int : null,
      meetUserLogo:
          map['meetUserLogo'] != null ? map['meetUserLogo'] as String : null,
      mobile: map['mobile'] != null ? map['mobile'] as String : null,
      monthPrice:
          map['monthPrice'] != null ? map['monthPrice'].toInt() as int : null,
      nightPrice:
          map['nightPrice'] != null ? map['nightPrice'].toInt() as int : null,
      orderRemarkInfo: map['orderRemarkInfo'] != null
          ? map['orderRemarkInfo'] as String
          : null,
      price: map['price'] != null ? map['price'].toInt() as int : null,
      qq: map['qq'] != null ? map['qq'] as String : null,
      releaseNickName: map['releaseNickName'] != null
          ? map['releaseNickName'] as String
          : null,
      releaseUserId: map['releaseUserId'] != null
          ? map['releaseUserId'].toInt() as int
          : null,
      releaseUserType: map['releaseUserType'] != null
          ? map['releaseUserType'].toInt() as int
          : null,
      serviceType:
          map['serviceType'] != null ? map['serviceType'] as String : null,
      status: map['status'] != null ? map['status'].toInt() as int : null,
      extraItemPrice: map['extraItemPrice'] != null
          ? Map<String, int>.from(map['extraItemPrice'])
          : null,
      timePrice: map['timePrice'] != null
          ? Map<String, int>.from(map['timePrice'])
          : null,
      tradeNo: map['tradeNo'] != null ? map['tradeNo'] as String : null,
      type: map['type'] != null ? map['type'].toInt() as int : null,
      unlockGold:
          map['unlockGold'] != null ? map['unlockGold'].toInt() as int : null,
      wx: map['wx'] != null ? map['wx'] as String : null,
      autoAt: map['autoAt'] != null ? map['autoAt'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ReservationRecordModel.fromJson(String source) =>
      ReservationRecordModel.fromMap(
          json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ReservationRecordModel(appointmentTime: ${appointmentTime?.value}, buyerId: $buyerId, buyerNickName: $buyerNickName, complaint: $complaint, endAt: $endAt, extraItemPrice: $extraItemPrice, feedback: $feedback, meetNickName: $meetNickName, meetType: $meetType, meetUserId: $meetUserId, meetUserLogo: $meetUserLogo, mobile: $mobile, monthPrice: $monthPrice, nightPrice: $nightPrice, orderRemarkInfo: ${orderRemarkInfo?.value}, price: $price, qq: $qq, releaseNickName: $releaseNickName, releaseUserId: $releaseUserId, releaseUserType: $releaseUserType, serviceType: ${serviceType?.value}, status: ${status?.value}, timePrice: $timePrice, tradeNo: $tradeNo, type: $type, unlockGold: $unlockGold, wx: $wx, autoAt: $autoAt)';
  }

  @override
  bool operator ==(covariant ReservationRecordModel other) {
    if (identical(this, other)) return true;

    return other.appointmentTime?.value == appointmentTime?.value &&
        other.buyerId == buyerId &&
        other.buyerNickName == buyerNickName &&
        other.complaint == complaint &&
        other.endAt == endAt &&
        other.extraItemPrice == extraItemPrice &&
        other.feedback == feedback &&
        other.meetNickName == meetNickName &&
        other.meetType == meetType &&
        other.meetUserId == meetUserId &&
        other.meetUserLogo == meetUserLogo &&
        other.mobile == mobile &&
        other.monthPrice == monthPrice &&
        other.nightPrice == nightPrice &&
        other.orderRemarkInfo?.value == orderRemarkInfo?.value &&
        other.price == price &&
        other.qq == qq &&
        other.releaseNickName == releaseNickName &&
        other.releaseUserId == releaseUserId &&
        other.releaseUserType == releaseUserType &&
        other.serviceType?.value == serviceType?.value &&
        other.status?.value == status?.value &&
        other.timePrice == timePrice &&
        other.tradeNo == tradeNo &&
        other.type == type &&
        other.unlockGold == unlockGold &&
        other.wx == wx &&
        other.autoAt == autoAt;
  }

  @override
  int get hashCode {
    return appointmentTime.hashCode ^
        buyerId.hashCode ^
        buyerNickName.hashCode ^
        complaint.hashCode ^
        endAt.hashCode ^
        extraItemPrice.hashCode ^
        feedback.hashCode ^
        meetNickName.hashCode ^
        meetType.hashCode ^
        meetUserId.hashCode ^
        meetUserLogo.hashCode ^
        mobile.hashCode ^
        monthPrice.hashCode ^
        nightPrice.hashCode ^
        orderRemarkInfo.hashCode ^
        price.hashCode ^
        qq.hashCode ^
        releaseNickName.hashCode ^
        releaseUserId.hashCode ^
        releaseUserType.hashCode ^
        serviceType.hashCode ^
        status.hashCode ^
        timePrice.hashCode ^
        tradeNo.hashCode ^
        type.hashCode ^
        unlockGold.hashCode ^
        wx.hashCode ^
        autoAt.hashCode;
  }
}
