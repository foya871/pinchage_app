part of 'api.dart';

extension ApiIM on _Api {
  ///获取直播列表数据
  Future<dynamic> getQnCdn() async {
    try {
      final resp = await httpInstance.get(
        url: 'broker/chat/getQnCdn',
      );
      return resp;
    } catch (e) {
      return null;
    }
  }
}
