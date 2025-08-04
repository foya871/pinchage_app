import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../components/compensation_cell/compensation_item_cell.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../event_bus/event_bus.dart';
import '../../../event_bus/events/events.dart';
import '../../../http/api/api.dart';
import '../../../model/community/meet_user_model.dart';
import '../../../utils/color.dart';
import '../discovery_controller.dart';

// releaseUserType 1: 商家发布 2: 个人 3: 城市代理
class MerchantReleasePage extends StatefulWidget {
  const MerchantReleasePage(
      {super.key,
      required this.userId,
      required this.releaseUserType,
      this.isHot = false,
      this.city = ''});
  final int userId;
  final int releaseUserType;
  final bool isHot;
  final String city;

  @override
  State<MerchantReleasePage> createState() => _MerchantReleasePageState();
}

class _MerchantReleasePageState extends State<MerchantReleasePage>
    with TickerProviderStateMixin {
  final _pageSize = 20;
  final PagingController<int, MeetUserModel> _pagingController =
      PagingController(firstPageKey: 1);
  late final TabController menuController;
  List<String> addressList = ['地区'];
  String? cityName;

  StreamSubscription? subscription;


  @override
  void initState() {
    super.initState();
    if (widget.city != '') {
      cityName = widget.city;
    }
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    Get.find<DiscoveryController>()
        .filterCriteriaModel
        ?.hotCity
        ?.forEach((element) {
      addressList.add(element.name!);
    });
    menuController = TabController(length: addressList.length, vsync: this);
    subscription = EventBusInst.listen<CityNameEvent>((event) {
      if (mounted) {
        setState(() {
          cityName = event.cityName;
        });
        _pagingController.refresh();
      }
    });
  }

  @override
  void dispose() {
    subscription?.cancel();
    _pagingController.dispose();
    menuController.dispose();
    super.dispose();
  }

  void _initListData(int pageKey) {
    Api.getUserReleaseList(
      userId: widget.userId,
      page: pageKey,
      pageSize: _pageSize,
      hot: widget.isHot,
      cityName: cityName,
      releaseUserType: widget.releaseUserType,
    ).then((value) {
      if (value.length < _pageSize) {
        _pagingController.appendLastPage(value);
      } else {
        _pagingController.appendPage(value, pageKey + 1);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    bool showCity = widget.releaseUserType == 1 && widget.isHot == false;
    return Column(
      children: [
        if (showCity)
          Container(
            height: 49.w,
            width: 368.w,
            color: COLOR.color_F6F2EF,
            padding: EdgeInsets.only(left: 10.w, right: 10.w),
            child: TabBar(
              controller: menuController,
              isScrollable: true,
              labelPadding: EdgeInsets.only(right: 24.w),
              tabAlignment: TabAlignment.start,
              onTap: (index) {
                if (index == 0) {
                  cityName = null;
                } else {
                  cityName = addressList[index];
                }
                _pagingController.refresh();
              },
              indicator: const BoxDecoration(
                color: COLOR.transparent,
              ),
              labelStyle: TextStyle(
                fontSize: 12.w,
                color: COLOR.color_C74E42,
              ),
              unselectedLabelStyle: TextStyle(
                fontSize: 12.w,
                color: COLOR.color_666666,
              ),
              dividerColor: COLOR.transparent,
              tabs: addressList.map((e) => Tab(text: e)).toList(),
            ),
          ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: RefreshIndicator(
              onRefresh: () async {
                _pagingController.refresh();
              },
              child: PagedGridView<int, MeetUserModel>(
                padding: EdgeInsets.zero,
                pagingController: _pagingController,
                addAutomaticKeepAlives: true,
                showNoMoreItemsIndicatorAsGridChild: false,
                showNewPageProgressIndicatorAsGridChild: false,
                showNewPageErrorIndicatorAsGridChild: false,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 18 / 28,
                  mainAxisSpacing: 8.w,
                  crossAxisSpacing: 8.w,
                ),
                builderDelegate: PagedChildBuilderDelegate(
                  itemBuilder: (context, item, index) =>
                      CompensationItemCell(model: item),
                  noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                  noItemsFoundIndicatorBuilder: (context) => const NoData(),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
