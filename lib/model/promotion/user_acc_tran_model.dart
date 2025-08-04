import 'dart:convert';

class UserAccTranModel {
  final int? amount;
  final int? balanceSurplus;
  final String? chCode;
  final String? createdAt;
  final int? currencyType;
  final int? deductAmount;
  final String? desc;
  final String? device;
  final int? giveGold;
  final int? goldSurplus;
  final bool? isFirstReVip;
  final int? mark;
  final String? nikeName;
  final int? operatorId;
  final int? ownerId;
  final String? ownerLogo;
  final String? ownerNickName;
  final int? payType;
  final int? productId;
  final int? productVersion;
  final int? rechargeMoney;
  final String? remark;
  final String? title;
  final String? tradeNo;
  final int? tranSource;
  final int? tranType;
  final String? updatedAt;
  final int? userId;
  final String? userRegAt;

  UserAccTranModel({
    this.amount,
    this.balanceSurplus,
    this.chCode,
    this.createdAt,
    this.currencyType,
    this.deductAmount,
    this.desc,
    this.device,
    this.giveGold,
    this.goldSurplus,
    this.isFirstReVip,
    this.mark,
    this.nikeName,
    this.operatorId,
    this.ownerId,
    this.ownerLogo,
    this.ownerNickName,
    this.payType,
    this.productId,
    this.productVersion,
    this.rechargeMoney,
    this.remark,
    this.title,
    this.tradeNo,
    this.tranSource,
    this.tranType,
    this.updatedAt,
    this.userId,
    this.userRegAt,
  });

  UserAccTranModel copyWith({
    int? amount,
    int? balanceSurplus,
    String? chCode,
    String? createdAt,
    int? currencyType,
    int? deductAmount,
    String? desc,
    String? device,
    int? giveGold,
    int? goldSurplus,
    bool? isFirstReVip,
    int? mark,
    String? nikeName,
    int? operatorId,
    int? ownerId,
    String? ownerLogo,
    String? ownerNickName,
    int? payType,
    int? productId,
    int? productVersion,
    int? rechargeMoney,
    String? remark,
    String? title,
    String? tradeNo,
    int? tranSource,
    int? tranType,
    String? updatedAt,
    int? userId,
    String? userRegAt,
  }) {
    return UserAccTranModel(
      amount: amount ?? this.amount,
      balanceSurplus: balanceSurplus ?? this.balanceSurplus,
      chCode: chCode ?? this.chCode,
      createdAt: createdAt ?? this.createdAt,
      currencyType: currencyType ?? this.currencyType,
      deductAmount: deductAmount ?? this.deductAmount,
      desc: desc ?? this.desc,
      device: device ?? this.device,
      giveGold: giveGold ?? this.giveGold,
      goldSurplus: goldSurplus ?? this.goldSurplus,
      isFirstReVip: isFirstReVip ?? this.isFirstReVip,
      mark: mark ?? this.mark,
      nikeName: nikeName ?? this.nikeName,
      operatorId: operatorId ?? this.operatorId,
      ownerId: ownerId ?? this.ownerId,
      ownerLogo: ownerLogo ?? this.ownerLogo,
      ownerNickName: ownerNickName ?? this.ownerNickName,
      payType: payType ?? this.payType,
      productId: productId ?? this.productId,
      productVersion: productVersion ?? this.productVersion,
      rechargeMoney: rechargeMoney ?? this.rechargeMoney,
      remark: remark ?? this.remark,
      title: title ?? this.title,
      tradeNo: tradeNo ?? this.tradeNo,
      tranSource: tranSource ?? this.tranSource,
      tranType: tranType ?? this.tranType,
      updatedAt: updatedAt ?? this.updatedAt,
      userId: userId ?? this.userId,
      userRegAt: userRegAt ?? this.userRegAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amount': amount,
      'balanceSurplus': balanceSurplus,
      'chCode': chCode,
      'createdAt': createdAt,
      'currencyType': currencyType,
      'deductAmount': deductAmount,
      'desc': desc,
      'device': device,
      'giveGold': giveGold,
      'goldSurplus': goldSurplus,
      'isFirstReVip': isFirstReVip,
      'mark': mark,
      'nikeName': nikeName,
      'operatorId': operatorId,
      'ownerId': ownerId,
      'ownerLogo': ownerLogo,
      'ownerNickName': ownerNickName,
      'payType': payType,
      'productId': productId,
      'productVersion': productVersion,
      'rechargeMoney': rechargeMoney,
      'remark': remark,
      'title': title,
      'tradeNo': tradeNo,
      'tranSource': tranSource,
      'tranType': tranType,
      'updatedAt': updatedAt,
      'userId': userId,
      'userRegAt': userRegAt,
    };
  }

  factory UserAccTranModel.fromMap(Map<String, dynamic> map) {
    return UserAccTranModel(
      amount: map['amount']?.toInt(),
      balanceSurplus: map['balanceSurplus']?.toInt(),
      chCode: map['chCode'] as String?,
      createdAt: map['createdAt'] as String?,
      currencyType: map['currencyType']?.toInt(),
      deductAmount: map['deductAmount']?.toInt(),
      desc: map['desc'] as String?,
      device: map['device'] as String?,
      giveGold: map['giveGold']?.toInt(),
      goldSurplus: map['goldSurplus']?.toInt(),
      isFirstReVip: map['isFirstReVip'] as bool?,
      mark: map['mark']?.toInt(),
      nikeName: map['nikeName'] as String?,
      operatorId: map['operatorId']?.toInt(),
      ownerId: map['ownerId']?.toInt(),
      ownerLogo: map['ownerLogo'] as String?,
      ownerNickName: map['ownerNickName'] as String?,
      payType: map['payType']?.toInt(),
      productId: map['productId']?.toInt(),
      productVersion: map['productVersion']?.toInt(),
      rechargeMoney: map['rechargeMoney']?.toInt(),
      remark: map['remark'] as String?,
      title: map['title'] as String?,
      tradeNo: map['tradeNo'] as String?,
      tranSource: map['tranSource']?.toInt(),
      tranType: map['tranType']?.toInt(),
      updatedAt: map['updatedAt'] as String?,
      userId: map['userId']?.toInt(),
      userRegAt: map['userRegAt'] as String?,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserAccTranModel.fromJson(String source) =>
      UserAccTranModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'UserAccTranListModel(amount: $amount, balanceSurplus: $balanceSurplus, chCode: $chCode, createdAt: $createdAt, currencyType: $currencyType, deductAmount: $deductAmount, desc: $desc, device: $device, giveGold: $giveGold, goldSurplus: $goldSurplus, isFirstReVip: $isFirstReVip, mark: $mark, nikeName: $nikeName, operatorId: $operatorId, ownerId: $ownerId, ownerLogo: $ownerLogo, ownerNickName: $ownerNickName, payType: $payType, productId: $productId, productVersion: $productVersion, rechargeMoney: $rechargeMoney, remark: $remark, title: $title, tradeNo: $tradeNo, tranSource: $tranSource, tranType: $tranType, updatedAt: $updatedAt, userId: $userId, userRegAt: $userRegAt)';
  }

  @override
  bool operator ==(covariant UserAccTranModel other) {
    if (identical(this, other)) return true;

    return other.amount == amount &&
        other.balanceSurplus == balanceSurplus &&
        other.chCode == chCode &&
        other.createdAt == createdAt &&
        other.currencyType == currencyType &&
        other.deductAmount == deductAmount &&
        other.desc == desc &&
        other.device == device &&
        other.giveGold == giveGold &&
        other.goldSurplus == goldSurplus &&
        other.isFirstReVip == isFirstReVip &&
        other.mark == mark &&
        other.nikeName == nikeName &&
        other.operatorId == operatorId &&
        other.ownerId == ownerId &&
        other.ownerLogo == ownerLogo &&
        other.ownerNickName == ownerNickName &&
        other.payType == payType &&
        other.productId == productId &&
        other.productVersion == productVersion &&
        other.rechargeMoney == rechargeMoney &&
        other.remark == remark &&
        other.title == title &&
        other.tradeNo == tradeNo &&
        other.tranSource == tranSource &&
        other.tranType == tranType &&
        other.updatedAt == updatedAt &&
        other.userId == userId &&
        other.userRegAt == userRegAt;
  }

  @override
  int get hashCode {
    return amount.hashCode ^
        balanceSurplus.hashCode ^
        chCode.hashCode ^
        createdAt.hashCode ^
        currencyType.hashCode ^
        deductAmount.hashCode ^
        desc.hashCode ^
        device.hashCode ^
        giveGold.hashCode ^
        goldSurplus.hashCode ^
        isFirstReVip.hashCode ^
        mark.hashCode ^
        nikeName.hashCode ^
        operatorId.hashCode ^
        ownerId.hashCode ^
        ownerLogo.hashCode ^
        ownerNickName.hashCode ^
        payType.hashCode ^
        productId.hashCode ^
        productVersion.hashCode ^
        rechargeMoney.hashCode ^
        remark.hashCode ^
        title.hashCode ^
        tradeNo.hashCode ^
        tranSource.hashCode ^
        tranType.hashCode ^
        updatedAt.hashCode ^
        userId.hashCode ^
        userRegAt.hashCode;
  }
}
