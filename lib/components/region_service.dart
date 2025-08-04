import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/model/community/province_model.dart';

class RegionService {
  static List<ProvinceModel>? _cachedProvinces;

  static Future<List<ProvinceModel>> loadProvincesWithCities() async {
    if (_cachedProvinces != null) return _cachedProvinces!;

    try {
      final String jsonStr =
          await rootBundle.loadString('assets/json/province_city_json.json');

      final List<dynamic> jsonList = json.decode(jsonStr);
      _cachedProvinces =
          jsonList.map((json) => ProvinceModel.fromJson(json)).toList();

      return _cachedProvinces!;
    } catch (e) {
      return [];
    }
  }

  static Future<ProvinceModel?> findProvinceByCode(String code) async {
    final provinces = await loadProvincesWithCities();
    return provinces.firstWhereOrNull((p) => p.code == code);
  }

  static void clearCache() => _cachedProvinces = null;
}
