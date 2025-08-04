import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/utils/color.dart';

class PublishPriceInputView extends StatelessWidget {
  final RxString price;
  final RxString nightPrice;

  final TextEditingController priceEditingController = TextEditingController();
  final TextEditingController nightPriceEditingController =
      TextEditingController();

  PublishPriceInputView({
    super.key,
    required this.price,
    required this.nightPrice,
  });

  Widget _buildCircel() {
    return Container(
      width: 5.w,
      height: 5.w,
      decoration: const BoxDecoration(
        color: COLOR.color_C74E42,
        shape: BoxShape.circle,
      ),
    );
  }

  Widget _buildInputField({
    required bool showCircel,
    required TextEditingController controller,
    required RxString text,
    required String unit,
  }) {
    return Expanded(
      child: SizedBox(
        height: 60.w,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Row(
              children: [
                if (showCircel) _buildCircel(),
                if (showCircel) 7.w.horizontalSpace,
                Expanded(
                  child: Obx(() {
                    controller.text = text.value;
                    return TextField(
                      controller: controller,
                      keyboardType: TextInputType.number,
                      style: TextStyle(
                        fontSize: 15.w,
                        color: COLOR.color_333333,
                      ),
                      decoration: InputDecoration(
                        hintText: "请输入金额",
                        hintStyle: TextStyle(
                          fontSize: 15.w,
                          color: COLOR.color_999999,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                      onChanged: (value) {
                        text.value = value;
                      },
                    );
                  }),
                ),
                TextView(
                  text: unit,
                  fontSize: 15.w,
                  color: COLOR.color_999999,
                ),
              ],
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Divider(color: COLOR.color_E6DFDA, height: 1.w),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildInputField(
          showCircel: true,
          controller: priceEditingController,
          text: price,
          unit: '/次',
        ),
        15.w.horizontalSpace,
        _buildInputField(
          showCircel: false,
          controller: nightPriceEditingController,
          text: nightPrice,
          unit: '/晚',
        ),
      ],
    );
  }
}
