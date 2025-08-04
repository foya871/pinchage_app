import 'dart:convert';

class PromotionStatModel {
  final int? brokerage;
  final int? gold;
  final int? inviteOneNum;
  final int? inviteThreeNum;
  final int? inviteTwoNum;
  final int? inviteUserNum;
  final int? inviteUserPayNum;
  final int? remainingIntegral;

  PromotionStatModel({
    this.brokerage,
    this.gold,
    this.inviteOneNum,
    this.inviteThreeNum,
    this.inviteTwoNum,
    this.inviteUserNum,
    this.inviteUserPayNum,
    this.remainingIntegral,
  });

  PromotionStatModel copyWith({
    int? brokerage,
    int? gold,
    int? inviteOneNum,
    int? inviteThreeNum,
    int? inviteTwoNum,
    int? inviteUserNum,
    int? inviteUserPayNum,
    int? remainingIntegral,
  }) {
    return PromotionStatModel(
      brokerage: brokerage ?? this.brokerage,
      gold: gold ?? this.gold,
      inviteOneNum: inviteOneNum ?? this.inviteOneNum,
      inviteThreeNum: inviteThreeNum ?? this.inviteThreeNum,
      inviteTwoNum: inviteTwoNum ?? this.inviteTwoNum,
      inviteUserNum: inviteUserNum ?? this.inviteUserNum,
      inviteUserPayNum: inviteUserPayNum ?? this.inviteUserPayNum,
      remainingIntegral: remainingIntegral ?? this.remainingIntegral,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'brokerage': brokerage,
      'gold': gold,
      'inviteOneNum': inviteOneNum,
      'inviteThreeNum': inviteThreeNum,
      'inviteTwoNum': inviteTwoNum,
      'inviteUserNum': inviteUserNum,
      'inviteUserPayNum': inviteUserPayNum,
      'remainingIntegral': remainingIntegral,
    };
  }

  factory PromotionStatModel.fromMap(Map<String, dynamic> map) {
    return PromotionStatModel(
      brokerage: map['brokerage']?.toInt(),
      gold: map['gold']?.toInt(),
      inviteOneNum: map['inviteOneNum']?.toInt(),
      inviteThreeNum: map['inviteThreeNum']?.toInt(),
      inviteTwoNum: map['inviteTwoNum']?.toInt(),
      inviteUserNum: map['inviteUserNum']?.toInt(),
      inviteUserPayNum: map['inviteUserPayNum']?.toInt(),
      remainingIntegral: map['remainingIntegral']?.toInt(),
    );
  }

  String toJson() => json.encode(toMap());

  factory PromotionStatModel.fromJson(String source) =>
      PromotionStatModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'PromotionStatModel(brokerage: $brokerage, gold: $gold, inviteOneNum: $inviteOneNum, inviteThreeNum: $inviteThreeNum, inviteTwoNum: $inviteTwoNum, inviteUserNum: $inviteUserNum, inviteUserPayNum: $inviteUserPayNum, remainingIntegral: $remainingIntegral)';
  }

  @override
  bool operator ==(covariant PromotionStatModel other) {
    if (identical(this, other)) return true;

    return other.brokerage == brokerage &&
        other.gold == gold &&
        other.inviteOneNum == inviteOneNum &&
        other.inviteThreeNum == inviteThreeNum &&
        other.inviteTwoNum == inviteTwoNum &&
        other.inviteUserNum == inviteUserNum &&
        other.inviteUserPayNum == inviteUserPayNum &&
        other.remainingIntegral == remainingIntegral;
  }

  @override
  int get hashCode {
    return brokerage.hashCode ^
        gold.hashCode ^
        inviteOneNum.hashCode ^
        inviteThreeNum.hashCode ^
        inviteTwoNum.hashCode ^
        inviteUserNum.hashCode ^
        inviteUserPayNum.hashCode ^
        remainingIntegral.hashCode;
  }
}
