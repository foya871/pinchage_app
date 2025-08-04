/*
 * @Author: wangdazhuang
 * @Date: 2024-09-23 14:09:31
 * @LastEditTime: 2024-10-16 22:51:20
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /pinchage_app/lib/src/http/api/api_sys.dart
 */
part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiSys on _Api {
  Future<AppUpdateModel?> checkVersion() async {
    if (!kIsWeb) {
      try {
        final updates = await httpInstance.get<AppUpdateModel>(
            url: 'sys/version/update', complete: AppUpdateModel.fromJson);
        if (updates is AppUpdateModel && updates.hasNewVersion == true) {
          return updates;
        }
        return null;
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  /// 系统消息
  Future<List<SystemNoticeModel>?> fetchSystemNotice(
      {required int page, required int pageSize}) async {
    try {
      final resp = await httpInstance.get<SystemNoticeModel>(
        url: 'information/sys/notice',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: SystemNoticeModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<String> getNewCustomerService(String domain, String deviceId) async {
    try {
      final response = await httpInstance.get(
        url: '${domain}news/customer/sign/tourists',
        queryMap: {
          'deviceId': deviceId,
        },
        complete: ServiceModel.fromJson,
      );
      if (response != null) {
        ServiceModel serviceModel = response;
        return serviceModel.signUrl ?? "";
      }
      return "";
    } catch (e) {
      return "";
    }
  }

  ///系统公共(需要获取里面的精品应用--appCenterUrl)
  Future<String> getRecommendH5Url() async {
    try {
      final response = await httpInstance.get(
        url: 'url/recommend/getH5Url',
      );
      String url = response['url'];
      return url;
    } catch (e) {
      return "";
    }
  }

  Future<ProvincesCityModel?> getProvincesCityData() async {
    try {
      final response = await httpInstance.get(
        url: 'region/regionList',
        complete: ProvincesCityModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  Future<ProvincesCityModel?> getHotProvincesCityData() async {
    try {
      final response = await httpInstance.get(
        url: 'region/hotRegion',
        complete: ProvincesCityModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  Future<bool> getCityAgentShow() async {
    try {
      final response = await httpInstance.get(
        url: 'sys/get/cityAgentShow',
      );
      if (response == true) {
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }
}
