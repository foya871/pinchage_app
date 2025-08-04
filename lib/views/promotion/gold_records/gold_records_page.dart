import 'package:easy_rich_text/easy_rich_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/no_more/no_data.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/model/promotion/invite_model.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/views/promotion/promotion_controller.dart';

class GoldRecordsPage extends GetView<PromotionController> {
  const GoldRecordsPage({super.key});

  Widget _buildItem(InviteModel model) {
    final invited = model.fromNickName ?? '';
    final title = model.title ?? '';
    final amount = "${model.amount ?? 0}";
    final text = "刚刚 $invited 解锁 $title 获得$amount金币";

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      height: 32.w,
      alignment: Alignment.centerLeft,
      child: EasyRichText(
        defaultStyle: TextStyle(
          color: COLOR.color_333333,
          fontSize: 13.w,
        ),
        text,
        patternList: [
          EasyRichTextPattern(
            hasSpecialCharacters: true,
            targetString: invited,
            style: const TextStyle(
              color: COLOR.color_C74E42,
            ),
          ),
          EasyRichTextPattern(
            hasSpecialCharacters: true,
            targetString: title,
            style: const TextStyle(
              color: COLOR.color_C74E42,
            ),
          ),
          EasyRichTextPattern(
            hasSpecialCharacters: true,
            targetString: amount,
            style: const TextStyle(
              color: COLOR.color_C74E42,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TextView(text: "金币收益"),
        bottom: PreferredSize(
          preferredSize: Size.zero,
          child: Divider(
            color: Colors.black.withValues(alpha: 0.15),
            height: 0.5.w,
          ),
        ),
      ),
      body: Obx(
        () => controller.golds.isEmpty
            ? const NoData()
            : ListView.separated(
                padding: EdgeInsets.symmetric(vertical: 8.w),
                itemBuilder: (context, index) {
                  return _buildItem(controller.golds[index]);
                },
                itemCount: controller.golds.length,
                separatorBuilder: (BuildContext context, int index) {
                  return ImageView(
                    src: AppImagePath.promotion_dash,
                    height: 1.w,
                  );
                },
              ),
      ),
    );
  }
}
