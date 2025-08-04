import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/star_rate/simple_star_rating.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/utils/logger.dart';

import '../../../../routes/routes.dart';
import '../../../../utils/color.dart';
import '../../../../model/discovery/report_model.dart';
import '../../../../utils/utils.dart';
import 'report_picture_cell.dart';

class TeaReportItemCell extends StatefulWidget {
  const TeaReportItemCell({super.key, required this.model});
  final ReportModel model;

  @override
  State<TeaReportItemCell> createState() => _TeaReportItemCellState();
}

class _TeaReportItemCellState extends State<TeaReportItemCell> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    String conten = widget.model.info ?? '';
    int lines = Utils.linesOfText(conten,
        maxWidth: 344.w, style: TextStyle(fontSize: 13.w));
    bool isShowBottom = lines > 2;

    return Container(
      padding: EdgeInsets.only(left: 12.w, right: 12.w, top: 10.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.w),
        border: Border.all(color: COLOR.color_F6F2EF),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ImageView(
                src: widget.model.logo ?? '',
                width: 36.w,
                height: 36.w,
                borderRadius: BorderRadius.circular(18.w),
                defaultPlace: AppImagePath.app_default_avatar,
              ).onOpaqueTap(() {
                Get.toNamed(Routes.roleCenter, arguments: {'userId': widget.model.userId}); 
              }),
              SizedBox(width: 8.w),
              Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextView(
                        text: widget.model.nickName ?? '',
                        fontSize: 12.w,
                        fontWeight: FontWeight.w500,
                        color: COLOR.color_333333),
                    SizedBox(height: 1.w),
                    TextView(
                        text: '${Utils.dateFmt(widget.model.createdAt ?? '', [
                              'yyyy',
                              '.',
                              'mm',
                              '.',
                              'dd',
                              ' ',
                              'HH',
                              ':',
                              'mm'
                            ])}发布',
                        fontSize: 10.w,
                        color: COLOR.color_999999),
                  ])
            ],
          ),
          SizedBox(height: 13.w),
          TextView(
            text: '茶帖标题：${widget.model.meetUserTitle ?? '无'}',
            fontSize: 12.w,
            color: COLOR.color_666666,
          ).marginBottom(4.w),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              TextView(
                text: '消费情况：',
                fontSize: 12.w,
                color: COLOR.color_666666,
              ),
              TextView(
                text: '${widget.model.price}/P ${widget.model.nightPrice}/包夜',
                fontSize: 12.w,
                color: COLOR.color_C74E42,
              ),
            ],
          ).marginBottom(4.w),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              TextView(
                text: '妹子颜值：',
                fontSize: 12.w,
                color: COLOR.color_666666,
              ),
              SimpleStarRating(
                starCount: 5,
                rating: widget.model.appearanceLevel?.toDouble() ?? 0,
                spacing: 5.w,
                size: 13.w,
                filledIcon: ImageView(
                    src: AppImagePath.discovery_star_select,
                    width: 13.w,
                    height: 13.w),
                nonFilledIcon: ImageView(
                    src: AppImagePath.discovery_star_unselect,
                    width: 13.w,
                    height: 13.w),
              )
            ],
          ).marginBottom(4.w),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              TextView(
                text: '服务质量：',
                fontSize: 12.w,
                color: COLOR.color_666666,
              ),
              SimpleStarRating(
                starCount: 5,
                rating: widget.model.serveLevel?.toDouble() ?? 0,
                spacing: 5.w,
                size: 13.w,
                filledIcon: ImageView(
                    src: AppImagePath.discovery_star_select,
                    width: 13.w,
                    height: 13.w),
                nonFilledIcon: ImageView(
                    src: AppImagePath.discovery_star_unselect,
                    width: 13.w,
                    height: 13.w),
              )
            ],
          ),
          ReportPictureCell(pictures: widget.model.feedbackImg ?? []),
          SizedBox(
            width: 344.w,
            child: Text(conten,
                maxLines: isExpanded ? 10 : 2,
                overflow: TextOverflow.ellipsis,
                softWrap: true,
                style: TextStyle(
                  fontSize: 13.w,
                  color: COLOR.color_666666,
                )).marginSymmetric(vertical: 10.w),
          ),
          Visibility(
            visible: isShowBottom,
            maintainState: true,
            replacement: Container(),
            child: SizedBox(
              height: 16.w,
              width: double.infinity,
              child: Center(
                child: ImageView(
                  src: isExpanded
                      ? AppImagePath.discovery_report_close
                      : AppImagePath.discovery_report_open,
                  width: 38.w,
                  height: 16.w,
                  fit: BoxFit.contain,
                ),
              ),
            ).marginBottom(10.w).onOpaqueTap(() {
              setState(() {
                isExpanded = !isExpanded;
              });
              logger.d('点击${isExpanded ? '收起' : '展开'}');
            }),
          )
        ],
      ),
    );
  }
}
