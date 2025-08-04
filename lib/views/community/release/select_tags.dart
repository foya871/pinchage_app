import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/app_bar/app_bar_view.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/community/release/release_community_page_controller.dart';

import '../../../assets/styles.dart';
import '../../../utils/color.dart';

class SelectTags extends StatelessWidget {
  SelectTags({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarView(
        titleText: "选择帖子专题",
      ),
      body: GetBuilder<ReleaseCommunityPageController>(
        builder: (_) {
          print("GetBuilder selectTopic = ${_.selectTopic.value}");
          return Column(
            children: [
              Expanded(
                  child: ListView.separated(
                      padding: EdgeInsets.symmetric(vertical: 13.w),
                      itemBuilder: (context, index) {
                        var topic = _.topics[index];
                        final isSelected =
                            _.selectTopic.value.name == topic.name;
                        return Container(
                            height: 44.w,
                            width: 368.w,
                            padding: EdgeInsets.symmetric(horizontal: 10.w),
                            alignment: Alignment.centerLeft,
                            decoration: BoxDecoration(
                                color: isSelected
                                    ? COLOR.color_C74E42
                                    : COLOR.hexColor("#1A999999"),
                                borderRadius: BorderRadius.circular(6.w)),
                            child: Text(
                              "#${topic.name}",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: kTextStyle(
                                isSelected ? Colors.white : COLOR.color_333333,
                                fontsize: 15.w,
                              ),
                            )).onTap(() {
                          _.selectTopic.value = topic;
                          _.update();
                        });
                      },
                      separatorBuilder: (context, index) => 10.verticalSpace,
                      itemCount: _.topics.length)),
              Container(
                width: 368.w,
                height: 44.w,
                alignment: Alignment.center,
                margin: EdgeInsets.symmetric(vertical: 15.w),
                decoration: BoxDecoration(
                    color: COLOR.color_C74E42,
                    borderRadius: BorderRadius.circular(20.w)),
                child: Text(
                  "确定",
                  style: kTextStyle(Colors.white,
                      fontsize: 16.w, weight: FontWeight.w500),
                ),
              ).onTap(() {
                _.topic.value = _.selectTopic.value;
                Get.back(result: true);
              }),
            ],
          ).marginSymmetric(horizontal: 16.w);
        },
      ),
    );
  }
}
