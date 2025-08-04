import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/model/community/city_model.dart';
import 'package:pinchage_app/model/community/province_model.dart';
import 'package:pinchage_app/utils/logger.dart';
import 'package:pinchage_app/views/promotion/publish/views/publish_select_base_dialog.dart';
import 'package:pinchage_app/views/promotion/publish/views/publish_selectable_picker_view.dart';
import 'package:tuple/tuple.dart';

class PublishSelectCityDialog extends PublishSelectBaseDialog {
  PublishSelectCityDialog({
    required this.provinces,
  }) : super(title: '选择城市');

  final List<ProvinceModel> provinces;

  final Rx<List<List<dynamic>>?> _options = Rx(null);
  final Rx<List<dynamic>?> _initialSelected = Rx(null);

  @override
  Widget buildPickerView() {
    _options.value = [provinces, provinces.first.cityList ?? []];
    _initialSelected.value = [
      provinces[0],
      (provinces.first.cityList ?? [])[0],
    ];

    return Obx(
      () => PublishSelectablePickerView<dynamic>(
        height: 240.w,
        columns: _options.value!,
        initialSelectedValues: _initialSelected.value,
        labelBuilder: (value) {
          // 根据类型返回名称
          if (value is ProvinceModel) return value.name ?? '';
          if (value is CityModel) return value.name ?? '';
          return value.toString();
        },
        onChanged: (columnIndex, selected) {
          logger.i("列$columnIndex  行$selected");

          if (columnIndex == 0 && selected is ProvinceModel) {
            // 第一列（省）变化 → 更新第二列（市）
            final cities = selected.cityList ?? [];
            _options.value![1] = cities;
            // 重置第二列选中到该省第一个市
            _initialSelected.value = [
              selected,
              if (cities.isNotEmpty) cities[0],
            ];
            _options.refresh();
          } else if (columnIndex == 1 && selected is CityModel) {
            // 第二列（市）变化 → 直接拿业务所需
            _initialSelected.value![1] = selected;
            debugPrint(
              '你选中了：${(_initialSelected.value![0] as ProvinceModel).name} / ${selected.name}',
            );
          }
        },
      ),
    );
  }

  @override
  Tuple2<ProvinceModel, CityModel>? onConfirm() {
    final Tuple2<ProvinceModel, CityModel> result =
        Tuple2(_initialSelected.value![0], _initialSelected.value![1]);
    return result;
  }
}
