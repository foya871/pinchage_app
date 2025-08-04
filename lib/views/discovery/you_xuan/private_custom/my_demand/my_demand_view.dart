import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../utils/color.dart';
import 'demand_list.dart';
import 'my_demand_controller.dart';

class MyDemandPage extends StatelessWidget {
  MyDemandPage({super.key});

  final MyDemandController controller = Get.put(MyDemandController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('我的需求'),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1.w),
          child: Divider(
            height: 1.w,
            color: COLOR.color_F0F0F0,
          ),
        ),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            Obx(
              () => Container(
                  margin: EdgeInsets.only(top: 15.w, bottom: 15.w),
                  height: 30.w,
                  child: Theme(
                    data: Theme.of(context).copyWith(
                      tabBarTheme: const TabBarTheme(
                        indicator: BoxDecoration(), // 无需下划线
                        indicatorColor: Colors.transparent,
                        dividerColor: Colors.transparent, // 关键点！禁用下划线颜色
                        indicatorSize: TabBarIndicatorSize.label,
                      ),
                    ),
                    child: TabBar(
                      controller: controller.demandTabController,
                      isScrollable: true,
                      tabAlignment: TabAlignment.start,
                      indicatorPadding: EdgeInsets.zero,
                      overlayColor: WidgetStateProperty.all(COLOR.transparent),
                      padding: EdgeInsets.zero,
                      labelPadding: EdgeInsets.only(right: 10.w),
                      tabs: ['进行中', '已完成'].map((e) {
                        final isSelected = e == controller.tabIndex.value;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: 64.w,
                          height: 30.w,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? COLOR.color_c74e42
                                : COLOR.color_999999.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(15.w),
                          ),
                          child: Center(
                            child: AnimatedDefaultTextStyle(
                              duration: const Duration(milliseconds: 200),
                              style: TextStyle(
                                color: isSelected
                                    ? COLOR.white
                                    : COLOR.color_666666,
                                fontSize: isSelected ? 14.w : 13.w,
                              ),
                              child: Text(e),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  )),
            ),
            Expanded(
              child: TabBarView(
                controller: controller.demandTabController,
                children: [
                  DemandListPage(status: 1, mySplit: 1),
                  DemandListPage(status: 2, mySplit: 1),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
