class ChatItemMessageModel {
  int? total;
  List<ChatItemMessageModelData>? data;
  String? domain;

  ChatItemMessageModel({this.total, this.data, this.domain});

  ChatItemMessageModel.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    if (json['data'] != null) {
      data = <ChatItemMessageModelData>[];
      json['data'].forEach((v) {
        data!.add(new ChatItemMessageModelData.fromJson(v));
      });
    }
    domain = json['domain'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total'] = this.total;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['domain'] = this.domain;
    return data;
  }
}

class ChatItemMessageModelData {
  String? content;
  String? producerLogo;
  String? producerName;
  int? producerUserId;
  int? producerIdentity;
  int? consumerUserId;
  int? informationType;
  String? msgActionDesc;
  int? gold;
  String? ticketType;
  String? quoteMsg;
  String? createdAt;
  String? updatedAt;

  ChatItemMessageModelData(
      {this.content,
      this.producerLogo,
      this.producerName,
      this.producerUserId,
      this.producerIdentity,
      this.consumerUserId,
      this.informationType,
      this.msgActionDesc,
      this.gold,
      this.ticketType,
      this.quoteMsg,
      this.createdAt,
      this.updatedAt});

  ChatItemMessageModelData.fromJson(Map<String, dynamic> json) {
    content = json['content'];
    producerLogo = json['producerLogo'];
    producerName = json['producerName'];
    producerUserId = json['producerUserId'];
    producerIdentity = json['producerIdentity'];
    consumerUserId = json['consumerUserId'];
    informationType = json['informationType'];
    msgActionDesc = json['msgActionDesc'];
    gold = json['gold'];
    ticketType = json['ticketType'];
    quoteMsg = json['quoteMsg'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['content'] = this.content;
    data['producerLogo'] = this.producerLogo;
    data['producerName'] = this.producerName;
    data['producerUserId'] = this.producerUserId;
    data['producerIdentity'] = this.producerIdentity;
    data['consumerUserId'] = this.consumerUserId;
    data['informationType'] = this.informationType;
    data['msgActionDesc'] = this.msgActionDesc;
    data['gold'] = this.gold;
    data['ticketType'] = this.ticketType;
    data['quoteMsg'] = this.quoteMsg;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
