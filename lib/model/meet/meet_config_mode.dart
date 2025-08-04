import 'dart:convert';

class MeetConfigModel {
  final String? createdAt;
  final String? id;
  final String? text;
  final int? type;
  final String? updatedAt;

  MeetConfigModel({
    this.createdAt,
    this.id,
    this.text,
    this.type,
    this.updatedAt,
  });

  MeetConfigModel copyWith({
    String? createdAt,
    String? id,
    String? text,
    int? type,
    String? updatedAt,
  }) {
    return MeetConfigModel(
      createdAt: createdAt ?? this.createdAt,
      id: id ?? this.id,
      text: text ?? this.text,
      type: type ?? this.type,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'id': id,
      'text': text,
      'type': type,
      'updatedAt': updatedAt,
    };
  }

  factory MeetConfigModel.fromMap(Map<String, dynamic> map) {
    return MeetConfigModel(
      createdAt: map['createdAt'] != null ? map['createdAt'] as String : null,
      id: map['id'] != null ? map['id'] as String : null,
      text: map['text'] != null ? map['text'] as String : null,
      type: map['type'] != null ? map['type'] as int : null,
      updatedAt: map['updatedAt'] != null ? map['updatedAt'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory MeetConfigModel.fromJson(String source) =>
      MeetConfigModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'MeetConfigModel(createdAt: $createdAt, id: $id, text: $text, type: $type, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(covariant MeetConfigModel other) {
    if (identical(this, other)) return true;

    return other.createdAt == createdAt &&
        other.id == id &&
        other.text == text &&
        other.type == type &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return createdAt.hashCode ^
        id.hashCode ^
        text.hashCode ^
        type.hashCode ^
        updatedAt.hashCode;
  }
}
