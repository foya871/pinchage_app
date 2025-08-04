part of 'api.dart';

extension ApiPromotion on _Api {
  Future<IncomeInviteModel?> fetchCarouselList() async {
    try {
      final resp = await httpInstance.get(
        url: "user/carouselList",
        complete: IncomeInviteModel.fromMap,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<PromotionStatModel?> fetchPromotionStat() async {
    try {
      final resp = await httpInstance.get(
        url: "user/makeMoneyStat",
        complete: PromotionStatModel.fromMap,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<bool> withdrawal({
    required String accountNo,
    required double money,
    required int payType,
    required int purType,
    required String receiptName,
  }) async {
    try {
      await httpInstance.post(
        url: "wd/apply",
        body: {
          "accountNo": accountNo,
          "money": money,
          "payType": payType,
          "purType": purType,
          "receiptName": receiptName,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<ReleaseCriteriaModel?> getReleaseCriteria() async {
    try {
      final resp = await httpInstance.get(
        url: "meet/user/getReleaseCriteria",
        complete: ReleaseCriteriaModel.fromMap,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<List<UserAccTranModel>?> fetchUserAccTranList({
    required int currencyType,
    int? mark,
    int? page,
    int? pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: "user/acc/tranList",
        complete: UserAccTranModel.fromMap,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<bool> brokerRemarks({
    String? appointmentTime,
    String? orderRemarkInfo,
    String? serviceType,
    required String tradeNo,
  }) async {
    try {
      await httpInstance.post(
        url: "broker/remarks",
        body: {
          "appointmentTime": appointmentTime,
          "orderRemarkInfo": orderRemarkInfo,
          "serviceType": serviceType,
          "tradeNo": tradeNo,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> orderComplete({
    required int status,
    required String tradeNo,
  }) async {
    try {
      await httpInstance.post(
        url: "meet/user/orderComplete",
        body: {
          "status": status,
          "tradeNo": tradeNo,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }
}
