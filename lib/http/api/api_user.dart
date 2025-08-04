part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiUser on _Api {
  /// 关注或者取消关注
  ///[isAttention] true 已关注 false 未关注
  Future<bool> followOrUnfollow(
      {required int toUserId, required isAttention}) async {
    try {
      await httpInstance.post(
        url: isAttention ? 'user/attention/cancel' : 'user/attention',
        body: {'toUserId': toUserId},
      );
      return true;
    } catch (e) {
      logger.e(e);
      return false;
    }
  }

  Future<bool> getFollowStatus({required int toUserId}) async {
    try {
      final resp = await httpInstance.get<AttentionModel>(
          url: 'user/isAttention',
          queryMap: {'toUserId': toUserId},
          complete: AttentionModel.fromJson);
      return resp.attention ?? false;
    } catch (e) {
      logger.e(e);
      return false;
    }
  }

  ///提交邀请码
  Future<bool> submitInviteCode({required String inviteCode}) async {
    try {
      await httpInstance.post(
        url: 'user/bind/inviteCode',
        body: {'inviteCode': inviteCode},
      );
      return true;
    } catch (e) {
      logger.e(e);
      return false;
    }
  }

  /// 获取用户发布列表
  Future<List<MeetUserModel>> getUserReleaseList({
    required int userId,
    required int page,
    required int pageSize,
    required int releaseUserType,
    int type = 1,
    int status = 0,
    String? cityName,
    bool? hot,
  }) async {
    Map<String, dynamic> queryMap = {
      'userId': userId,
      'page': page,
      'pageSize': pageSize,
      'type': type,
      'status': status,
      'releaseUserType': releaseUserType,
      'cityName': cityName,
      'hot': hot,
    };
    try {
      final resp = await httpInstance.get<MeetUserModel>(
        url: 'user/meet/userReleaseList',
        queryMap: queryMap,
        complete: MeetUserModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }
}
