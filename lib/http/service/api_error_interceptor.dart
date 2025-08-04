/*
 * @Author: wangdazhuang
 * @Date: 2024-10-19 09:25:19
 * @LastEditTime: 2025-06-10 19:24:49
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /51luanlun_app/lib/http/service/api_error_interceptor.dart
 */

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../services/storage_service.dart';
import 'api_const.dart';
import 'api_sp_code.dart';
import 'api_sp_code_handler.dart';

///特殊请求错误拦截器
abstract class ApiErrorInterceptor {
  static const magicCode = -12345;

  static void Function(DioException, ErrorInterceptorHandler)? onError =
      (error, handler) async {
    final resp = error.response;
    if (resp == null || resp.data == null) {
      handler.reject(error);
      return;
    }
    final data = resp.data;
    final code = data["code"] ?? magicCode;

    if (code == ApiSpCodeEnum.refreshToken) {
      final headers = resp.headers.map;
      const refreshTokenKey = 'refresh-authorization';
      if (headers.keys.contains(refreshTokenKey)) {
        final value = headers[refreshTokenKey] ?? [];
        if (value.isNotEmpty == true) {
          final newToken = value.first;
          await Get.find<StorageService>().setToken(newToken);
        }
      }
    }

    ///处理特殊业务码
    if (ApiConst.spCodes.contains(code)) {
      await ApiSpCodeHandler.handle(code: code, response: resp);
      handler.resolve(resp);
    } else {
      handler.reject(error);
    }
  };
}
