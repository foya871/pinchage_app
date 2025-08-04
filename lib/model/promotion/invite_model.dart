import 'dart:convert';

class IncomeInviteModel {
  final List<InviteModel>? incomeList;
  final List<InviteModel>? inviteList;

  IncomeInviteModel({
    this.incomeList,
    this.inviteList,
  });

  factory IncomeInviteModel.fromMap(Map<String, dynamic> map) {
    return IncomeInviteModel(
      incomeList: (map['incomeList'] as List?)
          ?.map((e) => InviteModel.fromMap(e as Map<String, dynamic>))
          .toList(),
      inviteList: (map['inviteList'] as List?)
          ?.map((e) => InviteModel.fromMap(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'incomeList': incomeList?.map((e) => e.toMap()).toList(),
      'inviteList': inviteList?.map((e) => e.toMap()).toList(),
    };
  }

  String toJson() => json.encode(toMap());

  factory IncomeInviteModel.fromJson(String source) =>
      IncomeInviteModel.fromMap(json.decode(source));
}

class InviteModel {
  final int? amount;
  final String? createdAt;
  final String? fromNickName;
  final String? title;
  final int? type;
  final String? updatedAt;

  InviteModel({
    this.amount,
    this.createdAt,
    this.fromNickName,
    this.title,
    this.type,
    this.updatedAt,
  });

  InviteModel copyWith({
    int? amount,
    String? createdAt,
    String? fromNickName,
    String? title,
    int? type,
    String? updatedAt,
  }) {
    return InviteModel(
      amount: amount ?? this.amount,
      createdAt: createdAt ?? this.createdAt,
      fromNickName: fromNickName ?? this.fromNickName,
      title: title ?? this.title,
      type: type ?? this.type,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amount': amount,
      'createdAt': createdAt,
      'fromNickName': fromNickName,
      'title': title,
      'type': type,
      'updatedAt': updatedAt,
    };
  }

  factory InviteModel.fromMap(Map<String, dynamic> map) {
    return InviteModel(
      amount: map['amount']?.toInt(),
      createdAt: map['createdAt'] as String?,
      fromNickName: map['fromNickName'] as String?,
      title: map['title'] as String?,
      type: map['type']?.toInt(),
      updatedAt: map['updatedAt'] as String?,
    );
  }

  String toJson() => json.encode(toMap());

  factory InviteModel.fromJson(String source) =>
      InviteModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'InviteModel(amount: $amount, createdAt: $createdAt, fromNickName: $fromNickName, title: $title, type: $type, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(covariant InviteModel other) {
    if (identical(this, other)) return true;

    return other.amount == amount &&
        other.createdAt == createdAt &&
        other.fromNickName == fromNickName &&
        other.title == title &&
        other.type == type &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return amount.hashCode ^
        createdAt.hashCode ^
        fromNickName.hashCode ^
        title.hashCode ^
        type.hashCode ^
        updatedAt.hashCode;
  }
}
