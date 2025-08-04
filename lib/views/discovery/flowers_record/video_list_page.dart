import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/components/short_widget/video_base_cell.dart';
import 'package:pinchage_app/views/discovery/flowers_record/video_list_page_controller.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';

class VideoListPage extends StatelessWidget {
  final int classifyId;

  const VideoListPage({super.key, required this.classifyId});

//
//   @override
//   State<VideoResultPage> createState() => _VideoResultPageState();
// }
//
// class _VideoResultPageState extends State<VideoResultPage> {
//   VideoResultPageController controller = Get.put(VideoResultPageController(widget.keyWord));

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: VideoListPageController(classifyId),
        tag: "page_video_list_$classifyId",
        builder: (_) {
          return EasyRefresh(
            controller: _.refreshController,
            onRefresh: () async {
              await _.loadData(1);
            },
            child: PagedGridView(
              scrollController: _.scrollController,
              padding: EdgeInsets.symmetric(vertical: 12.w, horizontal: 16.w),
              addAutomaticKeepAlives: true,
              pagingController: _.pagingController,
              showNoMoreItemsIndicatorAsGridChild: false,
              showNewPageProgressIndicatorAsGridChild: false,
              showNewPageErrorIndicatorAsGridChild: false,
              builderDelegate: PagedChildBuilderDelegate<dynamic>(
                noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                noItemsFoundIndicatorBuilder: (context) => const NoData(),
                itemBuilder: (context, item, index) {
                  return VideoBaseCell.small(
                    video: item,
                    showTopLeftBanner: false,
                    showTopRightBanner: false,
                  );
                },
              ),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisSpacing: 8.w,
                  mainAxisSpacing: 10.w,
                  crossAxisCount: 2,
                  childAspectRatio: 180.w / 142.w),
            ),
          );
        });
  }
//
// @override
// void didUpdateWidget(VideoResultPage oldWidget) {
//   super.didUpdateWidget(oldWidget);
//   if (oldWidget.keyWord != widget.keyWord) {
//     controller.pagingController.refresh();
//   }
// }
}
