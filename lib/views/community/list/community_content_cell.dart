import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinchage_app/generate/app_image_path.dart';

import '../../../components/text_view.dart';
import '../../../model/community/community_model.dart';
import '../../../utils/color.dart';

class CommunityContentCell extends StatelessWidget {
  const CommunityContentCell({
    super.key,
    required this.data,
    this.showTopics = true,
    this.showContent = false,
  });

  final CommunityModel data;
  final bool showTopics;
  final bool showContent; // 显示详情内容

  @override
  Widget build(BuildContext context) {
    // final topics = data.topic?.map((e) => "#$e").join(" ") ?? "";
    // data.topSortNum = 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showTopics)
          RichText(
            text: TextSpan(
              children: <InlineSpan>[
                if (data.topDynamic ?? false)
                  WidgetSpan(
                    child: Image.asset(
                      AppImagePath.community_icon_top_tag, //
                      width: 35.w,
                      height: 18.w,
                    ),
                  ),
                TextSpan(
                    text: data.title,
                    style: TextStyle(
                        color: COLOR.color_333333,
                        fontSize: 15.w,
                        fontWeight: FontWeight.w500)),
                TextSpan(
                    text: data.dynamicTypeText,
                    style: TextStyle(
                        color: COLOR.color_E0A75D,
                        fontSize: 15.w,
                        fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        if (!showTopics)
          TextView(
            text: data.title ?? '',
            color: COLOR.hexColor('#333333'),
            fontSize: 15.w,
            fontWeight: FontWeight.w500,
          ),
        if (showContent && data.contentText?.isNotEmpty == true) ...[
          10.verticalSpaceFromWidth,
          TextView(
            text: data.contentText ?? "",
            style: TextStyle(
                color: COLOR.color_666666,
                fontSize: 15.w,
                fontWeight: FontWeight.w500),
          )
        ]
      ],
    );
  }
}
