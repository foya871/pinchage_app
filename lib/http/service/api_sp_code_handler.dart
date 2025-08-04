/*
 * @Author: wangdazhuang
 * @Date: 2024-10-19 09:15:31
 * @LastEditTime: 2025-06-10 17:38:23
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /51luanlun_app/lib/http/service/api_sp_code_handler.dart
 */
import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';

import '../../services/storage_service.dart';
import '../api/login.dart';
import 'api_sp_code.dart';
import 'restart_app_dialog.dart';

/// 处理特殊业务码
abstract class ApiSpCodeHandler {
  ///处理特殊状态码
  static Future<void> handle({
    required int code,
    required dio.Response response,
  }) async {
    ///刷新Token
    if (code == ApiSpCodeEnum.refreshToken) {
      final headers = response.headers.map;
      const refreshTokenKey = 'refresh-authorization';
      if (headers.keys.contains(refreshTokenKey)) {
        final value = headers[refreshTokenKey] ?? [];
        if (value.isNotEmpty == true) {
          final newToken = value.first;
          await Get.find<StorageService>().setToken(newToken);
        }
      }
    } else if (code == ApiSpCodeEnum.tokenError ||
        code == ApiSpCodeEnum.user_not_exsit) {
      ///token解析错误 用户不存在
      final localStore = Get.find<StorageService>();
      await login(localStore.deviceId ?? '');
    } else {
      ///其他的情况
      RestartAppDialog.show(url: response.realUri.path, code: code);
    }
  }
}
