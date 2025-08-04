import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinchage_app/assets/styles.dart';
import 'package:pinchage_app/components/circle_image.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/model/comment/comment_model.dart';
import 'package:pinchage_app/utils/ad_jump.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/utils/utils.dart';
import 'package:pinchage_app/views/player/views/comment_sub_cell.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../http/service/api_service.dart';
import 'comment_list.dart';

class CommentCell extends StatefulWidget {
  final CommentModel model;
  final void Function(CommentModel) tap;
  final void Function(CommentModel, CommentModel) tapList;
  final void Function(CommentModel) likeLelvel1;
  final void Function(CommentModel, CommentModel) likeLevel2;
  final CommentsType type;
  final int? dynamicId;
  final int? videoId;

  const CommentCell({
    super.key,
    required this.model,
    this.videoId,
    this.dynamicId,
    required this.type,
    required this.tap,
    required this.tapList,
    required this.likeLelvel1,
    required this.likeLevel2,
  });

  @override
  State<StatefulWidget> createState() {
    return CommentCellState();
  }
}

class CommentCellState extends State<CommentCell> {
  //头像
  _buildLogo() {
    return Row(
      children: [
        CircleImage.network(
          widget.model.creator?.logo ?? '',
          size: 36.w,
        ),
        8.horizontalSpace,
        _buildName(),
      ],
    );
  }

  /// 获取二级回复
  Future getSecondCommentList() async {
    try {
      final params = widget.type == CommentTypeEnumValue.circle
          ? {"dynamicId": widget.dynamicId}
          : {"videoId": widget.videoId ?? 0};
      final s = await httpInstance.get(
        url: widget.type == CommentTypeEnumValue.circle
            ? "community/dynamic/commentList"
            : 'video/commentList',
        queryMap: {
          ...params,
          "page": 1,
          "pageSize": 100,
          "parentId": widget.model.commentId,
        },
        complete: CommentModel.fromJson,
      );
      if (s is List<CommentModel> == false) return;
      widget.model.replyItems = s ?? [];
      if (mounted) {
        setState(() {});
      }
    } catch (_) {}
  }

//名字
  _buildName() {
    return Text(
      widget.model.nickName ?? '',
      style: kTextStyle(
          widget.model.officialComment
              ? COLOR.color_18191c
              : COLOR.color_333333,
          fontsize: 14.w,
          weight: FontWeight.bold),
    );
  }

  Widget _buildTime() {
    return widget.model.officialComment
        ? Container(
            width: 57.w,
            height: 19.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: COLOR.hexColor('#FEE041'),
                borderRadius: BorderRadius.circular(10.5.w)),
            child: Text(
              '立即参与',
              style:
                  TextStyle(color: COLOR.hexColor('#0C0935'), fontSize: 11.w),
            ),
          ).marginOnly(left: 44.w, bottom: 10.w).onTap(() {
            kAdjump(widget.model.jumpUrl, 0);
          })
        : Row(
            textBaseline: TextBaseline.ideographic,
            children: [
              Container(
                height: 26.h,
                padding: EdgeInsets.symmetric(horizontal: 9.w),
                decoration: BoxDecoration(
                    color: const Color(0x1A999999),
                    borderRadius: BorderRadius.circular(20.w)),
                alignment: Alignment.center,
                child: Row(
                  children: [
                    Text(
                      '${widget.model.replyNum > 0 ? "${widget.model.replyNum}" : ""}回复',
                      style:
                          TextStyle(color: COLOR.color_333333, fontSize: 12.w),
                    ),
                    3.horizontalSpace,
                    ImageView(
                      src: AppImagePath.community_arrow_right,
                      width: 12.w,
                      color: COLOR.color_333333,
                    )
                  ],
                ),
              ).marginOnly(left: 44.w, right: 9.w).onTap(() {
                widget.tap(widget.model);
              }),
              Text(
                Utils.formatTime(widget.model.createdAt),
                style: TextStyle(
                    color: COLOR.color_959595, fontSize: 12.w, height: 1),
              ),
            ],
          ).marginBottom(10.w);
  }

  ///内容
  _buildContent() {
    final isShort = widget.type == CommentTypeEnumValue.short;
    return Text(
      widget.model.content,
      style: kTextStyle(
          widget.model.officialComment
              ? COLOR.color_B93FFF
              : isShort
                  ? COLOR.color_53575E
                  : COLOR.color_333333,
          fontsize: 15.w),
    ).marginOnly(bottom: 5.w, left: 44.w).onOpaqueTap(() {
      if (widget.model.officialComment) {
        kAdjump(widget.model.jumpUrl, {});
      }
    });
  }

  ///点赞和回复
  _buildLikeAndReply() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Obx(() => Image.asset(
              widget.model.isLike.value
                  ? 'AppImagePath.community_like_s'
                  : 'AppImagePath.community_like',
              width: 18.w,
              height: 18.w,
            ).onOpaqueTap(() {
              widget.likeLelvel1(widget.model);
            })),
        SizedBox(width: 8.w),
        Obx(() => Text(Utils.numFmt(widget.model.fakeLikes.value),
            style: kTextStyle(COLOR.hexColor("#BEBEBE"), fontsize: 12.w))),
        Text('回复', style: kTextStyle(COLOR.hexColor("#999"), fontsize: 12.w))
            .marginOnly(left: 20.w)
            .onOpaqueTap(() {
          widget.tap(widget.model);
        }),
      ],
    );
  }

  _buildExpand() {
    return widget.model.replyNum == 0 ||
            (widget.model.replyItems?.isEmpty ?? true)
        ? const SizedBox()
        : Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.w),
            margin: EdgeInsets.only(left: 44.w),
            decoration: BoxDecoration(
                color: const Color(0xff999999),
                borderRadius: BorderRadius.circular(6.w)),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ...widget.model.replyItems!.map((e) => CommentSubCell(
                        model: e,
                        tap: (subItem) {
                          widget.tapList(widget.model, subItem);
                        },
                        likeTap: (e) {
                          widget.likeLevel2(widget.model, e);
                        },
                      )),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      20.horizontalSpace,
                      Text("展开全部${widget.model.replyNum}条回复",
                              style: kTextStyle(COLOR.color_333333,
                                  fontsize: 12.w, weight: FontWeight.w600))
                          .marginLeft(8.w),
                      Icon(
                        Icons.expand_more,
                        size: 20.w,
                        color: COLOR.color_333333,
                      ),
                    ],
                  ).onOpaqueTap(() {
                    getSecondCommentList();
                  })
                ]),
          );
  }
  //
  // _buildRight() {
  //   return Expanded(
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         5.verticalSpace,
  //         _buildContent(),
  //         _buildTime(),
  //         _buildExpand(),
  //       ],
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLogo(),
        _buildContent(),
        _buildTime(),
        _buildExpand(),
      ],
    ).paddingBottom(15.w).onOpaqueTap(() {
      widget.tap(widget.model);
    });
  }
}
