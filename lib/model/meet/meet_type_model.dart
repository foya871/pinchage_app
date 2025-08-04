import 'dart:convert';

class MeetTypeModel {
  final String? createdAt;
  final String? id;
  final int? sortNum;
  final bool? status;
  final String? typeName;
  final String? updatedAt;
  MeetTypeModel({
    this.createdAt,
    this.id,
    this.sortNum,
    this.status,
    this.typeName,
    this.updatedAt,
  });

  MeetTypeModel copyWith({
    String? createdAt,
    String? id,
    int? sortNum,
    bool? status,
    String? typeName,
    String? updatedAt,
  }) {
    return MeetTypeModel(
      createdAt: createdAt ?? this.createdAt,
      id: id ?? this.id,
      sortNum: sortNum ?? this.sortNum,
      status: status ?? this.status,
      typeName: typeName ?? this.typeName,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'id': id,
      'sortNum': sortNum,
      'status': status,
      'typeName': typeName,
      'updatedAt': updatedAt,
    };
  }

  factory MeetTypeModel.fromMap(Map<String, dynamic> map) {
    return MeetTypeModel(
      createdAt: map['createdAt'] != null ? map['createdAt'] as String : null,
      id: map['id'] != null ? map['id'] as String : null,
      sortNum: map['sortNum'] != null ? map['sortNum'].toInt() as int : null,
      status: map['status'] != null ? map['status'] as bool : null,
      typeName: map['typeName'] != null ? map['typeName'] as String : null,
      updatedAt: map['updatedAt'] != null ? map['updatedAt'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory MeetTypeModel.fromJson(String source) =>
      MeetTypeModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'MeetTypeModel(createdAt: $createdAt, id: $id, sortNum: $sortNum, status: $status, typeName: $typeName, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(covariant MeetTypeModel other) {
    if (identical(this, other)) return true;

    return other.createdAt == createdAt &&
        other.id == id &&
        other.sortNum == sortNum &&
        other.status == status &&
        other.typeName == typeName &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return createdAt.hashCode ^
        id.hashCode ^
        sortNum.hashCode ^
        status.hashCode ^
        typeName.hashCode ^
        updatedAt.hashCode;
  }
}
