import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../components/grid_view/heighted_grid_view.dart';
import '../../../components/short_widget/video_base_cell.dart';
import '../../../utils/extension.dart';
import '../controllers/tag_videos_page_controller.dart';

class TagVideosPage extends GetView<TagVideosPageController> {
  const TagVideosPage({super.key});

  Widget _buildBody() => CustomScrollView(
        slivers: [
          Obx(() {
            final data = controller.data;
            final dataInited = controller.dataInited;
            return SliverGrid.builder(
              itemCount: data.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10.w,
                childAspectRatio: VideoBaseCell.smallAsp(baseHorizonW: 15.w),
                mainAxisSpacing: 10.w,
              ),
              itemBuilder: (context, index) =>
                  VideoBaseCell.small(video: data[index]),
            );
          })
        ],
      ).baseMarginHorizontal;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
            title: GetBuilder<TagVideosPageController>(
          init: controller,
          builder: (_) {
            return Text(
              _.tag.tagsTitle,
              style: TextStyle(
                  fontSize: 18.w,
                  color: const Color(0xff000000),
                  fontWeight: FontWeight.bold),
            );
          },
        )),
        body: BaseRefreshSimpleWidget(
          controller,
          child: _buildBody(),
        ),
      );
}
