import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/search/common_header.dart';
import '../../components/app_bg_view.dart';
import '../../components/text_view.dart';
import '../../utils/color.dart';
import 'search_page_controller.dart';

class SearchPage extends GetView<SearchPageController> {
  SearchPage({super.key}) : logic = Get.find<SearchPageController>();

  final SearchPageController logic;

  _buildAppBarView() {
    return AppBar(
      titleSpacing: 0,
      leading: Icon(
        Icons.arrow_back_ios,
        color: Colors.black54,
        size: 20.r,
      ).onTap(() => Get.back()),
      title: SearchViewCommonHeader(
          editingController: logic.searchTextController,
          onSearch: () {
            logic.startToSearch(
              logic.searchTextController.text,
            );
          }),
    );
  }

  _buildBodyView() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextView(
                text: "历史搜索",
                color: COLOR.color_333333,
                fontSize: 15.sp,
                fontWeight: FontWeight.w500,
              ),
              const Spacer(),
              Image.asset(
                AppImagePath.search_ic_clear,
                width: 18.w,
                height: 18.w,
              ).onTap(() => logic.clearHistory())
            ],
          ),
          13.verticalSpace,
          Container(
            constraints: BoxConstraints(minHeight: 64.h),
            child: _buildSearchHistory(),
          ),
          13.verticalSpace,
          _buildGuessSearchWord(),
          SizedBox(
            height: 10.h,
          ),
        ],
      ),
    ).marginSymmetric(horizontal: 16.w, vertical: 13.w);
  }

  _buildSearchHistory() {
    print("_buildSearchHistory");
    return GetBuilder<SearchPageController>(
        id: "history",
        builder: (logic) {
          return logic.history.isEmpty
              ? Container(
                  padding: const EdgeInsets.only(top: 10),
                  alignment: Alignment.center,
                  child: const Text(
                    "暂无历史记录",
                    style: TextStyle(fontSize: 13, color: COLOR.color_999999),
                  ),
                )
              : Wrap(
                  spacing: 9.w,
                  runSpacing: 6.w,
                  alignment: WrapAlignment.start,
                  children: logic.history
                      .map((e) => Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              AppBgView(
                                height: 32.w,
                                radius: 16.w,
                                backgroundColor:
                                    COLOR.color_999999.withOpacity(0.1),
                                padding: EdgeInsets.symmetric(horizontal: 15.w),
                                text: e,
                                textColor: COLOR.color_666666,
                                textSize: 14.w,
                              )
                            ],
                          ).onOpaqueTap(() {
                            logic.startToSearch(e);
                          }))
                      .toList(),
                );
        });
  }

  _buildGuessSearchWord() {
    return Obx(() => Wrap(
          spacing: 12.w,
          runSpacing: 9.h,
          children: List.generate(logic.classify.length, (index) {
            final item = logic.classify.value[index];
            return SizedBox(
              width: 160.w,
              child: Row(
                children: [
                  Text(
                    "${index + 1}. ${item.hotTitle ?? ''}",
                    style: TextStyle(
                        fontSize: 15.sp,
                        color: index <= 3
                            ? COLOR.color_333333
                            : COLOR.color_666666),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Visibility(
                      visible: item.mark == 2,
                      child: Image.asset(AppImagePath.search_ic_fire,
                          width: 15.w, height: 15.w))
                ],
              ),
            ).onTap(() {
              logic.startToSearch(item.hotTitle ?? "");
            }).marginOnly(left: 2.w);
          }),
        ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBarView(),
      body: _buildBodyView(),
    );
  }
}
