import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/components/base_refresh/base_refresh_widget.dart';
import 'package:pinchage_app/model/video_base_model.dart';
import 'package:pinchage_app/views/mine/favorite/controllers/mine_favorite_video_controller.dart';
import '../../../../components/no_more/no_data.dart';
import '../../../../components/short_widget/video_base_cell.dart';

class MineFavoritePage extends StatelessWidget {
  final title;

  const MineFavoritePage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    if (title == "视频") {
      final controller = Get.find<MineFavoriteVideoController>();
      return BaseRefreshWidget(
        controller,
        child: PagedGridView<int, VideoBaseModel>(
          padding: EdgeInsets.only(top: 10, left: 14.w, right: 14.w),
          addAutomaticKeepAlives: true,
          pagingController: controller.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) =>
                VideoBaseCell.small(video: item),
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 10.w,
              crossAxisSpacing: 8.w,
              crossAxisCount: 2,
              childAspectRatio: 182 / 134),
        ),
      );
    }

    // if (title == "G圈") {
    //   final controller = Get.find<MineFavoriteCommunityController>();
    //   return BaseRefreshWidget(controller,
    //       child: PagedListView<int, CommunityDateModel>(
    //           padding: EdgeInsets.only(top: 10, left: 14.w, right: 14.w),
    //           addAutomaticKeepAlives: true,
    //           pagingController: controller.pagingControllers,
    //           builderDelegate: PagedChildBuilderDelegate<CommunityDateModel>(
    //               firstPageProgressIndicatorBuilder: (context) =>
    //                   const SizedBox.shrink(),
    //               newPageProgressIndicatorBuilder: (context) =>
    //                   const SizedBox.shrink(),
    //               noMoreItemsIndicatorBuilder: (context) =>
    //                   const SizedBox.shrink(),
    //               noItemsFoundIndicatorBuilder: (context) => const NoData(),
    //               itemBuilder: (context, item, index) =>
    //                   CommunityDateCell(data: item))));
    // }
    return Container();
  }
}
