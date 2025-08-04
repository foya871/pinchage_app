import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/app_bar/app_bar_view.dart';
import 'package:pinchage_app/components/base_refresh/base_refresh_widget.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/no_more/no_data_scroll_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/model/mine/message_conter_model.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../controllers/new_followers_page_controller.dart';

class NewFollowersPage extends StatefulWidget {
  const NewFollowersPage({super.key});

  @override
  _NewFollowersPageState createState() => _NewFollowersPageState();
}

class _NewFollowersPageState extends State<NewFollowersPage> {
  final controller = Get.find<NewFollowersPageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_F5F5F5,
      appBar: AppBarView(
        titleText: '收藏',
      ),
      body: _bodyViews(),
    );
  }

  Widget _bodyViews() {
    return BaseRefreshWidget(
      controller,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        child: Obx(() => controller.messageItems.isNotEmpty
            ? ListView.builder(
                itemCount: controller.messageItems.length,
                itemBuilder: (context, index) =>
                    _itemView(controller.messageItems[index]),
              )
            : NoDataScrollView()),
      ),
    );
  }

  Widget _itemView(MessageConterModel model) {
    final isAttention = model.attentionHe ?? false;
    return Container(
      height: 72.w,
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: COLOR.color_EEEEEE),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        mainAxisSize: MainAxisSize.max,
        children: [
          Row(
            children: [
              ImageView(
                src: model.producerLogo ?? "",
                width: 44.w,
                height: 44.w,
                borderRadius: BorderRadius.circular(44.w),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextView(
                    text: model.producerName ?? "",
                    fontSize: 13.w,
                    color: COLOR.color_333333,
                    fontWeight: FontWeight.w500,
                  ),
                  Row(
                    children: [
                      TextView(
                        text: model.msgActionDesc ?? "",
                        fontSize: 11.w,
                        color: COLOR.color_999999,
                      ),
                      TextView(
                        text: model.updatedAt ?? "",
                        fontSize: 11.w,
                        color: COLOR.color_999999,
                      ),
                    ],
                  )
                ],
              ).marginLeft(6.w)
            ],
          ),
          ImageView(
            src: model.quoteMsg?.quoteSubImg ?? "",
            width: 44.w,
            height: 44.w,
            borderRadius: BorderRadius.circular(4.w),
          ),
        ],
      ),
    );
  }
}
