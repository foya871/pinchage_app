import 'dart:convert';

class MeetPriceRangeModel {
  final int? startPrice;
  final int? endPrice;
  final String? desc;
  MeetPriceRangeModel({
    this.startPrice,
    this.endPrice,
    this.desc,
  });

  MeetPriceRangeModel copyWith({
    int? startPrice,
    int? endPrice,
    String? desc,
  }) {
    return MeetPriceRangeModel(
      startPrice: startPrice ?? this.startPrice,
      endPrice: endPrice ?? this.endPrice,
      desc: desc ?? this.desc,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'startPrice': startPrice,
      'endPrice': endPrice,
      'desc': desc,
    };
  }

  factory MeetPriceRangeModel.fromMap(Map<String, dynamic> map) {
    return MeetPriceRangeModel(
      startPrice:
          map['startPrice'] != null ? map['startPrice'].toInt() as int : null,
      endPrice: map['endPrice'] != null ? map['endPrice'].toInt() as int : null,
      desc: map['desc'] != null ? map['desc'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory MeetPriceRangeModel.fromJson(String source) =>
      MeetPriceRangeModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'MeetPriceRangeModel(startPrice: $startPrice, endPrice: $endPrice, desc: $desc)';

  @override
  bool operator ==(covariant MeetPriceRangeModel other) {
    if (identical(this, other)) return true;

    return other.startPrice == startPrice &&
        other.endPrice == endPrice &&
        other.desc == desc;
  }

  @override
  int get hashCode => startPrice.hashCode ^ endPrice.hashCode ^ desc.hashCode;
}
