import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/app_bg_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/model/meet/price_criteria_model.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/logger.dart';
import 'package:pinchage_app/views/promotion/publish/views/publish_select_base_dialog.dart';
import 'package:pinchage_app/views/promotion/publish/views/publish_selectable_picker_view.dart';
import 'package:tuple/tuple.dart';

class PublishSelectConsumptionDialog extends PublishSelectBaseDialog {
  final List<List<PriceCriteriaModel>> prices;

  PublishSelectConsumptionDialog({required this.prices}) : super(title: '选择消费');

  final Rx<PriceCriteriaModel?> price = Rx(null);
  final Rx<PriceCriteriaModel?> nightPrice = Rx(null);

  _buildConsumptionForTimes() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Obx(
          () => AppBgView(
            width: 90.w,
            height: 30.w,
            backgroundColor: COLOR.color_999999.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(30.w / 2),
            text: "${price.value!.price}",
            textStyle: TextStyle(
              color: COLOR.color_333333,
              fontSize: 20.w,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        TextView(
          text: "/次",
          color: COLOR.color_333333,
          fontSize: 16.w,
          fontWeight: FontWeight.w500,
        )
      ],
    );
  }

  _buildConsumptionForDay() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Obx(
          () => AppBgView(
            width: 90.w,
            height: 30.w,
            backgroundColor: COLOR.color_999999.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(30.w / 2),
            text: "${nightPrice.value!.price}",
            textStyle: TextStyle(
              color: COLOR.color_333333,
              fontSize: 20.w,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        TextView(
          text: "/夜",
          color: COLOR.color_333333,
          fontSize: 16.w,
          fontWeight: FontWeight.w500,
        )
      ],
    );
  }

  _buildResult() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(child: _buildConsumptionForTimes()),
        Expanded(child: _buildConsumptionForDay())
      ],
    );
  }

  @override
  Widget buildPickerView() {
    price.value = prices[0][0];
    nightPrice.value = prices[1][0];

    return SizedBox(
      height: 359.w,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildResult(),
          Expanded(
            child: PublishSelectablePickerView<PriceCriteriaModel>(
              height: 330.w,
              columns: prices,
              labelBuilder: (value) {
                return "${value.price}";
              },
              onChanged: (col, val) {
                logger.i("列$col  行$val");
                if (col == 0) {
                  price.value = val;
                } else if (col == 1) {
                  nightPrice.value = val;
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  Tuple2<PriceCriteriaModel, PriceCriteriaModel>? onConfirm() {
    return Tuple2(price.value!, nightPrice.value!);
  }
}
