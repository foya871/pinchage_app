import 'dart:convert';

class HomeAIFliterHistoryModel {
  final String? createdAt;
  final int? endPrice;
  final String? meetUserType;
  final String? priceDesc;
  final String? provinceName;
  final int? startPrice;
  final String? updatedAt;
  final int? userId;

  HomeAIFliterHistoryModel({
    this.createdAt,
    this.endPrice,
    this.meetUserType,
    this.priceDesc,
    this.provinceName,
    this.startPrice,
    this.updatedAt,
    this.userId,
  });

  HomeAIFliterHistoryModel copyWith({
    String? createdAt,
    int? endPrice,
    String? meetUserType,
    String? priceDesc,
    String? provinceName,
    int? startPrice,
    String? updatedAt,
    int? userId,
  }) {
    return HomeAIFliterHistoryModel(
      createdAt: createdAt ?? this.createdAt,
      endPrice: endPrice ?? this.endPrice,
      meetUserType: meetUserType ?? this.meetUserType,
      priceDesc: priceDesc ?? this.priceDesc,
      provinceName: provinceName ?? this.provinceName,
      startPrice: startPrice ?? this.startPrice,
      updatedAt: updatedAt ?? this.updatedAt,
      userId: userId ?? this.userId,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'endPrice': endPrice,
      'meetUserType': meetUserType,
      'priceDesc': priceDesc,
      'provinceName': provinceName,
      'startPrice': startPrice,
      'updatedAt': updatedAt,
      'userId': userId,
    };
  }

  factory HomeAIFliterHistoryModel.fromMap(Map<String, dynamic> map) {
    return HomeAIFliterHistoryModel(
      createdAt: map['createdAt'] as String?,
      endPrice: map['endPrice']?.toInt() as int?,
      meetUserType: map['meetUserType'] as String?,
      priceDesc: map['priceDesc'] as String?,
      provinceName: map['provinceName'] as String?,
      startPrice: map['startPrice']?.toInt() as int?,
      updatedAt: map['updatedAt'] as String?,
      userId: map['userId']?.toInt() as int?,
    );
  }

  String toJson() => json.encode(toMap());

  factory HomeAIFliterHistoryModel.fromJson(String source) =>
      HomeAIFliterHistoryModel.fromMap(
          json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'HomeAIFliterHistoryModel(createdAt: $createdAt, endPrice: $endPrice, meetUserType: $meetUserType, priceDesc: $priceDesc, provinceName: $provinceName, startPrice: $startPrice, updatedAt: $updatedAt, userId: $userId)';
  }

  @override
  bool operator ==(covariant HomeAIFliterHistoryModel other) {
    if (identical(this, other)) return true;

    return other.createdAt == createdAt &&
        other.endPrice == endPrice &&
        other.meetUserType == meetUserType &&
        other.priceDesc == priceDesc &&
        other.provinceName == provinceName &&
        other.startPrice == startPrice &&
        other.updatedAt == updatedAt &&
        other.userId == userId;
  }

  @override
  int get hashCode {
    return createdAt.hashCode ^
        endPrice.hashCode ^
        meetUserType.hashCode ^
        priceDesc.hashCode ^
        provinceName.hashCode ^
        startPrice.hashCode ^
        updatedAt.hashCode ^
        userId.hashCode;
  }
}
