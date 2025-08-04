import 'dart:convert';

class PriceCriteriaModel {
  final int price;
  final int type;
  PriceCriteriaModel({
    required this.price,
    required this.type,
  });

  PriceCriteriaModel copyWith({
    int? price,
    int? type,
  }) {
    return PriceCriteriaModel(
      price: price ?? this.price,
      type: type ?? this.type,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'price': price,
      'type': type,
    };
  }

  factory PriceCriteriaModel.fromMap(Map<String, dynamic> map) {
    return PriceCriteriaModel(
      price: map['price'].toInt() as int,
      type: map['type'].toInt() as int,
    );
  }

  String toJson() => json.encode(toMap());

  factory PriceCriteriaModel.fromJson(String source) =>
      PriceCriteriaModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'PriceCriteriaModel(price: $price, type: $type)';

  @override
  bool operator ==(covariant PriceCriteriaModel other) {
    if (identical(this, other)) return true;

    return other.price == price && other.type == type;
  }

  @override
  int get hashCode => price.hashCode ^ type.hashCode;
}
