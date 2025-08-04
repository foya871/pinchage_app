class FansFollowerModel {
  bool? blogger;
  int? bu;
  int? dynNum;
  bool attention = true; // 使用这个字段。默认为true。
  bool? isAttention; // 关注列表返回的字段。不准确
  String? logo;
  String? nickName;
  String? personSign;
  int? userId;
  int? vipType;
  int? workNum;

  FansFollowerModel(
      {this.blogger,
      this.bu,
      this.dynNum,
      this.attention = true,
      this.isAttention = true,
      this.logo,
      this.nickName,
      this.personSign,
      this.userId,
      this.vipType,
      this.workNum});

  FansFollowerModel.fromJson(Map<String, dynamic> json) {
    blogger = json['blogger'];
    bu = json['bu'];
    dynNum = json['dynNum'];
    isAttention = json['isAttention'];
    logo = json['logo'];
    nickName = json['nickName'];
    personSign = json['personSign'];
    userId = json['userId'];
    vipType = json['vipType'];
    workNum = json['workNum'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['blogger'] = this.blogger;
    data['bu'] = this.bu;
    data['dynNum'] = this.dynNum;
    data['isAttention'] = this.isAttention;
    data['logo'] = this.logo;
    data['nickName'] = this.nickName;
    data['personSign'] = this.personSign;
    data['userId'] = this.userId;
    data['vipType'] = this.vipType;
    data['workNum'] = this.workNum;
    return data;
  }
}
