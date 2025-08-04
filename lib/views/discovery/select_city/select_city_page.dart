import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:tuple/tuple.dart';

import '../../../components/app_bg_view.dart';
import 'select_city_controller.dart';

class SelectCityPage extends GetView<SelectCityController> {
  const SelectCityPage({super.key});

  Widget _buildSearchView() {
    return AppBgView(
      height: 38.w,
      radius: 19.w,
      backgroundColor: COLOR.color_999999.withValues(alpha: 0.1),
      child: Row(
        children: [
          18.horizontalSpace,
          Image.asset(
            AppImagePath.discovery_icon_search,
            width: 17.w,
            height: 17.w,
          ),
          15.horizontalSpace,
          Expanded(
              child: TextField(
            style: TextStyle(color: COLOR.color_333333, fontSize: 14.w),
            controller: controller.textEditingController,
            onChanged: (text) {
              controller.filterBySearchKeyword(text);
            },
            decoration: InputDecoration(
              isCollapsed: true,
              hintText: "输入城市名称或拼音查询",
              hintStyle: TextStyle(color: COLOR.color_898A8E, fontSize: 14.w),
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
          ))
        ],
      ),
    );
  }

  Widget _buildHotListView() {
    return Obx(() => Wrap(
          alignment: WrapAlignment.start,
          spacing: 5.w,
          runSpacing: 5.w,
          children: [
            ...controller.listHot.map((city) {
              return AppBgView(
                width: 118.w,
                height: 33.w,
                radius: 2.w,
                backgroundColor: COLOR.color_999999.withValues(alpha: 0.1),
                child: TextView(
                  text: city.name!,
                  fontSize: 14.w,
                  color: COLOR.color_666666,
                ),
              ).onOpaqueTap(() {
                Tuple4<String, String, String, String> tuple = Tuple4(
                    city.name ?? '',
                    city.code ?? '',
                    city.parentName ?? '',
                    city.parentCode ?? '');
                Get.back(result: tuple);
              });
            }),
          ],
        ));
  }

  Widget _buildSectionTitlesView() {
    var letters =
        List.generate(26, (i) => String.fromCharCode('A'.runes.first + i));
    letters.insert(0, "#");
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        ...letters.map((l) {
          return SizedBox(
            height: 16.w,
            child: TextView(
              text: l,
              color: COLOR.color_999999,
              fontSize: 14.w,
            ),
          );
        })
      ],
    ).paddingBottom(Get.mediaQuery.padding.bottom);
  }

  Widget _buildSectionTitle(String title) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 18.w),
      alignment: Alignment.centerLeft,
      child: TextView(
          text: title,
          fontSize: 16,
          color: COLOR.color_333333,
          fontWeight: FontWeight.w600),
    );
  }

  Widget _buildCell(String content) {
    return Obx(() => Container(
        height: 60.w,
        alignment: Alignment.centerLeft,
        padding: EdgeInsets.only(left: 16.w),
        child: TextView(
            text: content,
            fontSize: 16,
            color: controller.isSearching.value
                ? Colors.white
                : COLOR.color_999999)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const TextView(text: "切换城市"),
        ),
        body: Obx(() => Stack(
              alignment: Alignment.bottomRight,
              children: [
                CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: _buildSearchView()
                          .padding(EdgeInsets.only(left: 16.w, right: 14.w)),
                    ),
                    SliverToBoxAdapter(
                      child: 20.verticalSpace,
                    ),
                    SliverToBoxAdapter(
                      child: Row(
                        children: [
                          ImageView(
                            src: AppImagePath.discovery_hot_city,
                            width: 13.w,
                            height: 16.w,
                          ),
                          10.horizontalSpace,
                          TextView(
                            text: "热门城市",
                            fontSize: 16.w,
                            color: COLOR.color_333333,
                            fontWeight: FontWeight.w600,
                          )
                        ],
                      ).padding(EdgeInsets.only(left: 14.w, bottom: 10.w)),
                    ),
                    SliverToBoxAdapter(
                      child: _buildHotListView().paddingHorizontal(14.w),
                    ),
                    SliverToBoxAdapter(
                      child: 20.verticalSpace,
                    ),
                    ...controller.citys.entries
                        .where(
                            (entry) => entry.value.isNotEmpty) // Add this line
                        .map((city) {
                      return SliverMainAxisGroup(
                        slivers: [
                          SliverPersistentHeader(
                            pinned: true,
                            delegate: _StickyHeaderDelegate(
                              height: 40,
                              child: _buildSectionTitle(city.key),
                            ),
                          ),
                          // 城市列表
                          SliverList.builder(
                            itemCount: city.value.length,
                            itemBuilder: (context, index) {
                              return _buildCell(city.value[index].name!)
                                  .onOpaqueTap(() {
                                Tuple4<String, String, String, String> tuple =
                                    Tuple4(
                                        city.value[index].name!,
                                        city.value[index].code!,
                                        city.value[index].parentName ?? '',
                                        city.value[index].parentCode ?? '');
                                Get.back(result: tuple);
                              });
                            },
                          )
                        ],
                      );
                    })
                  ],
                ),
                _buildSectionTitlesView(),
              ],
            )));
  }
}

// 自定义悬浮标题代理
class _StickyHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double height;
  final Widget child;

  _StickyHeaderDelegate({required this.height, required this.child});

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      height: height,
      color: COLOR.color_999999.withValues(alpha: 0.1),
      child: child,
    );
  }

  @override
  double get maxExtent => height;

  @override
  double get minExtent => height;

  @override
  bool shouldRebuild(covariant _StickyHeaderDelegate oldDelegate) {
    return oldDelegate.child != child || oldDelegate.height != height;
  }
}
