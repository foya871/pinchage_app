import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/discovery/pin_cha/pin_cha_view.dart';
import 'package:pinchage_app/views/discovery/you_xuan/you_xuan_view.dart';

import '../../components/image_view.dart';
import '../../components/text_view.dart';
import '../../routes/routes.dart';
import '../../utils/color.dart';
import 'discovery_controller.dart';

class DiscoveryPage extends GetView<DiscoveryController> {
  const DiscoveryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(AppImagePath.discovery_appbar_bg),
                  fit: BoxFit.cover)),
        ),
        centerTitle: true,
        // 设置为true使title居中
        actions: [
          Obx(
            () => ImageView(
              src: controller.tabIndex.value == 0
                  ? AppImagePath.discovery_search
                  : AppImagePath.discovery_fillter,
              width: 24.w,
              height: 24.w,
            ).marginOnly(right: 20.w).onOpaqueTap(() {
              if (controller.tabIndex.value == 0) {
                controller.onClick('search');
              } else {
                _showFilterDialog();
              }
            }),
          ),
        ],
        leading: SizedBox(
          height: 24.w,
          child: Row(
            children: [
              ImageView(
                src: AppImagePath.discovery_location_icon,
                height: 24.w,
                width: 24.w,
              ).marginOnly(left: 16.w, right: 2.w),
              Obx(
                () => SizedBox(
                  width: 40.w,
                  child: Text(
                    controller.city.value,
                    style: TextStyle(
                        fontSize: 13.w,
                        color: Colors.white.withValues(alpha: 0.7),
                        overflow: TextOverflow.ellipsis),
                  ),
                ),
              ),
            ],
          ),
        ).onOpaqueTap(() async {
          final result = await Get.toNamed(Routes.selectCity);
          if (result != null) {
            controller.onCityChange(result.item1, result.item3);
          }
        }),
        leadingWidth: 85.w,
        title: SizedBox(
          width: 200.w, // 设置固定宽度
          child: Obx(() {
            return TabBar(
                padding: EdgeInsets.zero,
                controller: controller.tabController,
                isScrollable: false,
                labelPadding: EdgeInsets.symmetric(horizontal: 16.w),
                indicatorColor: Colors.transparent,
                dividerColor: Colors.transparent,
                onTap: (index) {
                  controller.tabIndex.value = index;
                },
                tabs: [
                  Tab(
                    child: ImageView(
                      src: controller.tabIndex.value == 0
                          ? AppImagePath.discovery_tab_pincha
                          : AppImagePath.discovery_tab_pincha_select,
                      height: 32.w,
                      width: 73.w,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Tab(
                    child: ImageView(
                      src: controller.tabIndex.value == 1
                          ? AppImagePath.discovery_tab_youxuan
                          : AppImagePath.discovery_tab_youxuan_select,
                      height: 32.w,
                      width: 73.w,
                      fit: BoxFit.contain,
                    ),
                  ),
                ]);
          }),
        ),
      ),
      body: TabBarView(
        controller: controller.tabController,
        children: [PinChaPage().keepAlive, YouXuanPage().keepAlive],
      ),
    );
  }

  /// 显示筛选弹窗
  void _showFilterDialog() {
    showDialog(
      context: Get.context!,
      barrierDismissible: true,
      useSafeArea: false,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      builder: (context) {
        return GestureDetector(
          onTap: () {
            Navigator.of(context).pop();
          },
          child: _FilterDialogContent(),
        );
      },
    );
  }
}

/// 筛选弹窗内容组件
class _FilterDialogContent extends StatefulWidget {
  @override
  State<_FilterDialogContent> createState() => _FilterDialogContentState();
}

class _FilterDialogContentState extends State<_FilterDialogContent>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    )..forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  /// 关闭弹窗
  Future<void> _closeDialog() async {
    await _animationController.reverse();
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: GestureDetector(
            onTap: () {}, // 阻止点击事件穿透
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, -1),
                end: Offset.zero,
              ).animate(
                CurvedAnimation(
                  parent: _animationController,
                  curve: Curves.easeOutQuart,
                ),
              ),
              child: Container(
                width: double.infinity,
                height: kToolbarHeight + 370.w,
                color: Colors.white,
                child: Scaffold(
                  appBar: _buildFilterAppBar(context),
                  body: _buildFilterBody(),
                ),
              ),
            ),
          ),
        )
      ],
    );
  }

  /// 构建筛选弹窗AppBar
  PreferredSizeWidget _buildFilterAppBar(BuildContext context) {
    return AppBar(
      title: const Text('筛选类型'),
      automaticallyImplyLeading: false,
      actions: [
        TextButton(
          onPressed: () {
            Get.find<DiscoveryController>().onConfirm();
            _closeDialog();
          },
          child: Text(
            '确认',
            style: TextStyle(
              color: COLOR.color_c74e42,
              fontSize: 14.w,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  /// 构建筛选弹窗Body
  Widget _buildFilterBody() {
    return GetBuilder<DiscoveryController>(builder: (controller) {
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        child: Column(
          children: [
            _buildTabBar(controller.ageTabController, controller.ageTabs),
            controller.cmTabs.length > 1
                ? _buildTabBar(controller.cmTabController, controller.cmTabs)
                : const SizedBox.shrink(),
            _buildTabBar(controller.cupTabController, controller.cupTabs),
            _buildTabBar(controller.sizeTabController, controller.sizeTabs),
            SizedBox(height: 10.w),
            _buildServiceTypeTitle(),
            _buildServiceTypeGrid(),
            SizedBox(height: 10.w),
          ],
        ),
      );
    });
  }

  /// 构建通用TabBar
  Widget _buildTabBar(TabController controller, List<Tab> tabs) {
    return SizedBox(
      height: 30.w,
      child: TabBar(
        controller: controller,
        tabs: tabs,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        labelPadding: EdgeInsets.symmetric(horizontal: 12.w),
        dividerColor: COLOR.transparent,
        indicator: const BoxDecoration(
          color: COLOR.transparent,
        ),
        labelStyle: TextStyle(
          fontSize: 12.w,
          color: COLOR.color_c74e42,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 12.w,
          color: COLOR.color_666666,
        ),
      ),
    );
  }

  /// 构建服务类型标题
  Widget _buildServiceTypeTitle() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        TextView(
          text: '服务类型',
          fontSize: 14.w,
          color: COLOR.color_333333,
          fontWeight: FontWeight.w600,
        ),
        SizedBox(width: 6.w),
        TextView(
          text: '(可多选)',
          fontSize: 12.w,
          color: COLOR.color_999999,
        ),
      ],
    ).marginOnly(left: 12.w, bottom: 10.w);
  }

  /// 构建服务类型网格
  Widget _buildServiceTypeGrid() {
    return Expanded(
        child: GridView.builder(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
        childAspectRatio: 68 / 30,
        mainAxisSpacing: 10.w,
        crossAxisSpacing: 7.w,
      ),
      itemCount: Get.find<DiscoveryController>().typeList.length,
      itemBuilder: (context, index) {
        final controller = Get.find<DiscoveryController>();
        final isSelected =
            controller.chosesList.contains(controller.typeList[index]);
        return Container(
          width: 68.w,
          height: 30.w,
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected
                ? COLOR.color_c74e42
                : COLOR.color_999999.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(15.w),
          ),
          child: TextView(
            text: controller.typeList[index],
            fontSize: 12.w,
            maxLines: 1,
            color: isSelected ? Colors.white : COLOR.color_666666,
            overflow: TextOverflow.ellipsis,
          ),
        ).onOpaqueTap(() {
          controller.onChoose(controller.typeList[index]);
        });
      },
    ));
  }
}
