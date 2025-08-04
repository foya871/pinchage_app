import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/model/meet_feedback/meet_feedback.dart';
import 'package:pinchage_app/utils/utils.dart';

import '../controller.dart';

class EvaluateWidget extends GetView<MeetGirlUserDetailController> {
  EvaluateWidget({super.key, required this.meetUserId})
      : controllerTag = Utils.generateUniqueString(meetUserId.toString());

  final int meetUserId;

  final String controllerTag;

  @override
  String? get tag => controllerTag;

  Widget _buildUserLogo(String src) {
    return SizedBox(
      width: 36.w,
      height: 36.w,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18.w),
        child: ImageView(src: src, fit: BoxFit.cover),
      ),
    );
  }

  static const int maxStarCount = 5;

  Widget _buildStar(int count) {
    return Row(
      spacing: 2.w,
      children: [
        for (int i = 0; i < count; i++)
          Image.asset(
            AppImagePath.icons_ic_star_1,
            width: 14.w,
          ),
        for (int i = 0; i < maxStarCount - count; i++)
          Image.asset(
            AppImagePath.icons_ic_star_0,
            width: 14.w,
          ),
      ],
    );
  }

  Widget _buildItem(BuildContext context, MeetFeedbackModel item, int index) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10.w),
      child: Column(
        children: [
          Row(
            children: [
              _buildUserLogo(item.logo ?? ''),
              SizedBox(width: 7.w),
              Text(
                '${item.nickName}',
                style: TextStyle(
                  fontSize: 14.w,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF333333),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(left: 43.w),
            child: Column(
              spacing: 10.w,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      '妹子颜值:',
                      style: TextStyle(
                          fontSize: 13.w, color: const Color(0xff333333)),
                    ),
                    SizedBox(
                      width: 2.w,
                    ),
                    _buildStar(item.appearanceLevel ?? 0),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      '服务质量:',
                      style: TextStyle(
                          fontSize: 13.w, color: const Color(0xff333333)),
                    ),
                    SizedBox(
                      width: 2.w,
                    ),
                    _buildStar(item.serveLevel ?? 0),
                  ],
                ),
                if (item.feedbackImg != null && item.feedbackImg!.isNotEmpty)
                  Wrap(
                    spacing: 10.w,
                    runSpacing: 10.w,
                    children: [
                      for (int i = 0; i < item.feedbackImg!.length; i++)
                        SizedBox(
                            width: 80.w,
                            height: 80.w,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10.w),
                              child: ImageView(
                                  src: item.feedbackImg![i], fit: BoxFit.cover),
                            )),
                    ],
                  ),
                if (item.info != null && item.info!.isNotEmpty)
                  Text(
                    '${item.info}',
                    style: TextStyle(
                        fontSize: 13.w, color: const Color(0xff666666)),
                  ),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        /// 回复
                        debugPrint('回复');
                        // SmartDialog.show(
                        //   alignment: Alignment.bottomCenter,
                        //   builder: (context) {
                        //     return Container(
                        //       width: 300.w,
                        //       height: 300.w,
                        //       color: Colors.red,
                        //       child: const Text('回复'),
                        //     );
                        //   },
                        //   tag: replyDialogTag,
                        // );
                        controller.showReplyEvaluateDialog(
                            item.nickName ?? '', item.id ?? '');
                      },
                      child: Image.asset(
                        AppImagePath.icons_ic_replay,
                        width: 56.w,
                      ),
                    ),
                    const Expanded(
                      child: SizedBox(),
                    ),
                    Text(
                      Utils.formatTime(item.createdAt?.toString() ?? ''),
                      style: TextStyle(
                          fontSize: 12.w, color: const Color(0xff999999)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PagedListView<int, MeetFeedbackModel>(
      padding: EdgeInsets.only(bottom: 100.w),
      pagingController: controller.pagingController,
      builderDelegate: PagedChildBuilderDelegate(
        itemBuilder: _buildItem,
      ),
    );
  }
}
