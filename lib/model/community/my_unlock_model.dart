class MyUnlockModel {
  int? releaseUserId;
  String? releaseNickName;
  int? toUserId;
  String? meetNickName;
  String? meetUserLogo;
  int? price;
  int? nightPrice;
  int? releaseUserType;
  int? unlockGold;
  String? tradeNo;
  bool? complaint;
  bool? feedback;

  MyUnlockModel(
      {this.releaseUserId,
      this.releaseNickName,
      this.toUserId,
      this.meetNickName,
      this.meetUserLogo,
      this.price,
      this.nightPrice,
      this.releaseUserType,
      this.unlockGold,
      this.tradeNo,
      this.complaint,
      this.feedback});

  MyUnlockModel.fromJson(Map<String, dynamic> json) {
    releaseUserId = json['releaseUserId'];
    releaseNickName = json['releaseNickName'];
    toUserId = json['toUserId'];
    meetNickName = json['meetNickName'];
    meetUserLogo = json['meetUserLogo'];
    price = json['price'];
    nightPrice = json['nightPrice'];
    releaseUserType = json['releaseUserType'];
    unlockGold = json['unlockGold'];
    tradeNo = json['tradeNo'];
    complaint = json['complaint'];
    feedback = json['feedback'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['releaseUserId'] = this.releaseUserId;
    data['releaseNickName'] = this.releaseNickName;
    data['toUserId'] = this.toUserId;
    data['meetNickName'] = this.meetNickName;
    data['meetUserLogo'] = this.meetUserLogo;
    data['price'] = this.price;
    data['nightPrice'] = this.nightPrice;
    data['releaseUserType'] = this.releaseUserType;
    data['unlockGold'] = this.unlockGold;
    data['tradeNo'] = this.tradeNo;
    data['complaint'] = this.complaint;
    data['feedback'] = this.feedback;
    return data;
  }
}
