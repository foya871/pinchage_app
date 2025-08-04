part of 'api.dart';

extension ApiPortray on _Api {
  //获取写真图片列表
  Future<List<PictureCellModel>> fetchPortrayList({
    int? sortType,
    bool? viewed,
    int? page = 1,
  }) async {
    List<PictureCellModel> result = await httpInstance.get(
        url: 'portray/getPictureList',
        queryMap: {
          'page': page,
          'pageSize': 10,
          'sortType': sortType,
          'viewed': viewed,
        },
        complete: PictureCellModel.fromJson);

    return result;
  }

  //获取写真分类列表 预留
  Future<List<dynamic>> fetchPortrayTypeList({
    int? sortType,
    bool? viewed,
    int? page = 1,
  }) async {
    List<dynamic> result = await httpInstance.get(
      url: '',
      queryMap: {
        'page': page,
        'pageSize': 10,
      },
      // complete: PictureCellModel.fromJson
    );

    return result;
  }

  //获取写真详情
  Future<PictureDetailModel> fetchPictureDetailById(int portrayPicId) async {
    PictureDetailModel result = await httpInstance.get(
        url: 'portray/getPictureDetailById',
        queryMap: {
          'portrayPicId': portrayPicId,
        },
        complete: PictureDetailModel.fromJson);

    return result;
  }

  //支付
  Future<void> toPay(int portrayPicId) async {
    await httpInstance.post(url: 'portray/pur', body: {
      'portrayPicId': portrayPicId,
    });
  }
}
