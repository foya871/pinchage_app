import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:pinchage_app/model/discovery/filter_critera_model.dart';
import 'package:pinchage_app/model/meet/price_criteria_model.dart';

class ReleaseCriteriaModel {
  final List<PriceCriteriaModel>? nightPrice;
  final List<PriceCriteriaModel>? price;
  final List<UserTags>? server;
  final List<UserTags>? type;
  ReleaseCriteriaModel({
    this.nightPrice,
    this.price,
    this.server,
    this.type,
  });

  ReleaseCriteriaModel copyWith({
    List<PriceCriteriaModel>? nightPrice,
    List<PriceCriteriaModel>? price,
    List<UserTags>? server,
    List<UserTags>? type,
  }) {
    return ReleaseCriteriaModel(
      nightPrice: nightPrice ?? this.nightPrice,
      price: price ?? this.price,
      server: server ?? this.server,
      type: type ?? this.type,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nightPrice': nightPrice?.map((x) => x.toMap()).toList(),
      'price': price?.map((x) => x.toMap()).toList(),
      'server': server?.map((x) => x.toJson()).toList(),
      'type': type?.map((x) => x.toJson()).toList(),
    };
  }

  factory ReleaseCriteriaModel.fromMap(Map<String, dynamic> map) {
    return ReleaseCriteriaModel(
      nightPrice: map['nightPrice'] != null
          ? List<PriceCriteriaModel>.from(
              (map['nightPrice'] as List).map<PriceCriteriaModel>(
                (x) => PriceCriteriaModel.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
      price: map['price'] != null
          ? List<PriceCriteriaModel>.from(
              (map['price'] as List).map<PriceCriteriaModel>(
                (x) => PriceCriteriaModel.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
      server: map['server'] != null
          ? List<UserTags>.from(
              (map['server'] as List).map<UserTags>(
                (x) => UserTags.fromJson(x as Map<String, dynamic>),
              ),
            )
          : null,
      type: map['type'] != null
          ? List<UserTags>.from(
              (map['type'] as List).map<UserTags>(
                (x) => UserTags.fromJson(x as Map<String, dynamic>),
              ),
            )
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ReleaseCriteriaModel.fromJson(String source) =>
      ReleaseCriteriaModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ReleaseCriteriaModel(nightPrice: $nightPrice, price: $price, server: $server, type: $type)';
  }

  @override
  bool operator ==(covariant ReleaseCriteriaModel other) {
    if (identical(this, other)) return true;

    return listEquals(other.nightPrice, nightPrice) &&
        listEquals(other.price, price) &&
        listEquals(other.server, server) &&
        listEquals(other.type, type);
  }

  @override
  int get hashCode {
    return nightPrice.hashCode ^
        price.hashCode ^
        server.hashCode ^
        type.hashCode;
  }
}

class NightPrice {
  final int? price;
  final int? type;
  NightPrice({
    this.price,
    this.type,
  });

  NightPrice copyWith({
    int? price,
    int? type,
  }) {
    return NightPrice(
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

  factory NightPrice.fromMap(Map<String, dynamic> map) {
    return NightPrice(
      price: map['price']?.toInt(),
      type: map['type']?.toInt(),
    );
  }

  String toJson() => json.encode(toMap());

  factory NightPrice.fromJson(String source) =>
      NightPrice.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'NightPrice(price: $price, type: $type)';

  @override
  bool operator ==(covariant NightPrice other) {
    if (identical(this, other)) return true;

    return other.price == price && other.type == type;
  }

  @override
  int get hashCode => price.hashCode ^ type.hashCode;
}

class Price {
  final int? price;
  final int? type;
  Price({
    this.price,
    this.type,
  });

  Price copyWith({
    int? price,
    int? type,
  }) {
    return Price(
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

  factory Price.fromMap(Map<String, dynamic> map) {
    return Price(
      price: map['price']?.toInt(),
      type: map['type']?.toInt(),
    );
  }

  String toJson() => json.encode(toMap());

  factory Price.fromJson(String source) =>
      Price.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'Price(price: $price, type: $type)';

  @override
  bool operator ==(covariant Price other) {
    if (identical(this, other)) return true;

    return other.price == price && other.type == type;
  }

  @override
  int get hashCode => price.hashCode ^ type.hashCode;
}

class Server {
  final String? tagName;
  final int? type;
  Server({
    this.tagName,
    this.type,
  });

  Server copyWith({
    String? tagName,
    int? type,
  }) {
    return Server(
      tagName: tagName ?? this.tagName,
      type: type ?? this.type,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tagName': tagName,
      'type': type,
    };
  }

  factory Server.fromMap(Map<String, dynamic> map) {
    return Server(
      tagName: map['tagName'] as String?,
      type: map['type']?.toInt(),
    );
  }

  String toJson() => json.encode(toMap());

  factory Server.fromJson(String source) =>
      Server.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'Server(tagName: $tagName, type: $type)';

  @override
  bool operator ==(covariant Server other) {
    if (identical(this, other)) return true;

    return other.tagName == tagName && other.type == type;
  }

  @override
  int get hashCode => tagName.hashCode ^ type.hashCode;
}

class Type {
  final String? tagName;
  final int? type;
  Type({
    this.tagName,
    this.type,
  });

  Type copyWith({
    String? tagName,
    int? type,
  }) {
    return Type(
      tagName: tagName ?? this.tagName,
      type: type ?? this.type,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tagName': tagName,
      'type': type,
    };
  }

  factory Type.fromMap(Map<String, dynamic> map) {
    return Type(
      tagName: map['tagName'] as String?,
      type: map['type']?.toInt(),
    );
  }

  String toJson() => json.encode(toMap());

  factory Type.fromJson(String source) =>
      Type.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'Type(tagName: $tagName, type: $type)';

  @override
  bool operator ==(covariant Type other) {
    if (identical(this, other)) return true;

    return other.tagName == tagName && other.type == type;
  }

  @override
  int get hashCode => tagName.hashCode ^ type.hashCode;
}
