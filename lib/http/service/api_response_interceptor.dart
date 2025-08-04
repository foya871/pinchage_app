/*
 * @Author: wangdazhuang
 * @Date: 2024-10-19 09:35:46
 * @LastEditTime: 2025-06-09 13:46:17
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/http/api_response_interceptor.dart
 */

import 'package:dio/dio.dart';
import 'base_repsponse_model.dart';
import 'api_decrypt.dart';

/// 响应拦截器
abstract class ApiResponseInterceptor {
  static const _http400Code = 400;

  ///http码非200
  static void _statusCodeNot200(
      Response<dynamic> response, ResponseInterceptorHandler handler) {
    final statusCode = response.statusCode!;
    final request = response.requestOptions;
    final data = response.data ?? {};
    handler.reject(
      DioException.badResponse(
        statusCode: statusCode,
        requestOptions: request,
        response: Response(
          statusCode: statusCode,
          requestOptions: request,
          data: BaseRespModel.fromJson(data),
        ),
      ),
    );
  }

  static void Function(Response<dynamic>, ResponseInterceptorHandler)?
      onResponse = (response, handler) {
    assert(response.statusCode != null, 'http statusCode must not be null!');
    final request = response.requestOptions;
    int statusCode = response.statusCode!;
    //处理http状态码非200的情况
    if (statusCode != 200) {
      _statusCodeNot200(response, handler);
      return;
    }
    //数据异常 data不存在或者没按照标准返回
    if (response.data == null || response.data is Map == false) {
      handler.reject(DioException(
          requestOptions: request, message: "response data doese not exsit"));
      return;
    }
    //业务层状态码非200
    final res = response.data as Map<String, dynamic>;
    assert(res.keys.contains("code") == true, "response must contain code");
    final code = res["code"];
    // 比如1019这种情况 yu额不足
    if (code != 200) {
      ///// 作为异常抛出
      final model = BaseRespModel.fromJson(res);
      handler.reject(
        DioException.badResponse(
          statusCode: _http400Code,
          requestOptions: request,
          response: Response(
            statusCode: _http400Code,
            data: model,
            requestOptions: request,
          ),
        ),
      );
      return;
    }
    //成功的情况 statusCode == 200  && {code:200,data:xxx,msg:'success'}
    Map<String, dynamic> successBodyData = res;
    if (successBodyData.containsKey("encData")) {
      final {
        "encData": v,
      } = successBodyData;
      final resultData = ApiDecrypt.decrypt(v);
      successBodyData.remove("encData");
      successBodyData["data"] = resultData;
    }
    handler.resolve(Response(
      requestOptions: request,
      data: BaseRespModel.fromJson(successBodyData),
    ));
    return;
  };
}
