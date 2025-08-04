class ActivityListPageModel {
  String? id;
  int? actId;
  String? actTitle;
  String? actSubTitle;
  String? actScope;
  String? actStartAt;
  String? actEndAt;
  int? jumpType;
  String? actUrl;
  String? coverPicture;
  String? altPicture;
  String? actInitiator;
  String? actRule;
  String? actReward;
  String? actRemark;
  int? status;
  int? type;
  int? weight;
  Null? remove;
  String? createdAt;
  String? updatedAt;

  ActivityListPageModel(
      {this.id,
      this.actId,
      this.actTitle,
      this.actSubTitle,
      this.actScope,
      this.actStartAt,
      this.actEndAt,
      this.jumpType,
      this.actUrl,
      this.coverPicture,
      this.altPicture,
      this.actInitiator,
      this.actRule,
      this.actReward,
      this.actRemark,
      this.status,
      this.type,
      this.weight,
      this.remove,
      this.createdAt,
      this.updatedAt});

  ActivityListPageModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    actId = json['actId'];
    actTitle = json['actTitle'];
    actSubTitle = json['actSubTitle'];
    actScope = json['actScope'];
    actStartAt = json['actStartAt'];
    actEndAt = json['actEndAt'];
    jumpType = json['jumpType'];
    actUrl = json['actUrl'];
    coverPicture = json['coverPicture'];
    altPicture = json['altPicture'];
    actInitiator = json['actInitiator'];
    actRule = json['actRule'];
    actReward = json['actReward'];
    actRemark = json['actRemark'];
    status = json['status'];
    type = json['type'];
    weight = json['weight'];
    remove = json['remove'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['actId'] = this.actId;
    data['actTitle'] = this.actTitle;
    data['actSubTitle'] = this.actSubTitle;
    data['actScope'] = this.actScope;
    data['actStartAt'] = this.actStartAt;
    data['actEndAt'] = this.actEndAt;
    data['jumpType'] = this.jumpType;
    data['actUrl'] = this.actUrl;
    data['coverPicture'] = this.coverPicture;
    data['altPicture'] = this.altPicture;
    data['actInitiator'] = this.actInitiator;
    data['actRule'] = this.actRule;
    data['actReward'] = this.actReward;
    data['actRemark'] = this.actRemark;
    data['status'] = this.status;
    data['type'] = this.type;
    data['weight'] = this.weight;
    data['remove'] = this.remove;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
