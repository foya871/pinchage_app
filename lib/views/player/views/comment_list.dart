/*
 * @Author: wangdazhuang
 * @Date: 2024-08-28 19:50:08
 * @LastEditTime: 2025-02-21 13:55:47
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /pinchage_app/lib/views/player/views/comment_list.dart
 */

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/assets/styles.dart';
import 'package:pinchage_app/components/app_bg_view.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/no_more/no_data.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/player/views/comment_cell.dart';

import '../../../components/diolog/dialog.dart';
import '../../../http/api/api.dart';
import '../../../http/service/api_service.dart';
import '../../../model/comment/comment_model.dart';
import '../../../services/user_service.dart';

typedef CommentsType = int;

abstract class CommentTypeEnumValue {
  //播放器
  static const CommentsType player = 1;
  //短视频
  static const CommentsType short = 2;
  //社区
  static const CommentsType circle = 3;
}

class PlayCommentList extends StatefulWidget {
  final int? videoId;
  final int? dynamicId;
  final CommentsType type;
// 针对短视频
  final int? commentCount;
  const PlayCommentList({
    super.key,
    this.videoId,
    this.dynamicId,
    this.commentCount,
    required this.type,
  });

  @override
  State<StatefulWidget> createState() {
    return PlayerCommentsState();
  }
}

class PlayerCommentsState extends State<PlayCommentList> {
  int _page = 1;
  final _pageSize = 30;
  List<CommentModel> commentItems = [];
  bool requesting = false;
  final refreshController = EasyRefreshController();
  CommentModel? selectedItem;
  CommentModel? topModel;
  final controller = TextEditingController();
  final node = FocusNode();

  /// 刷新
  Future<IndicatorResult> onRefreshComments() async {
    _page = 1;
    final params = widget.type == CommentTypeEnumValue.circle
        ? {"dynamicId": widget.dynamicId}
        : {"videoId": widget.videoId ?? 0};
    try {
      final s = await httpInstance.get(
        url: widget.type == CommentTypeEnumValue.circle
            ? "community/dynamic/commentList"
            : "video/commentList",
        queryMap: {
          "page": _page,
          "pageSize": _pageSize,
          ...params,
        },
        complete: CommentModel.fromJson,
      );
      if (s is List<CommentModel> == false) {
        return IndicatorResult.fail;
      }
      commentItems = s;
      if (mounted) {
        setState(() {});
      }
      if (s.isEmpty) {
        return IndicatorResult.none;
      }
      return IndicatorResult.success;
    } catch (_) {
      return IndicatorResult.success;
    }
  }

  // 上拉加载更多
  Future<IndicatorResult> onLoadComments() async {
    /// 新番评论

    try {
      _page = _page + 1;
      final params = widget.type == CommentTypeEnumValue.circle
          ? {"dynamicId": widget.dynamicId}
          : {"videoId": widget.videoId ?? 0};
      final s = await httpInstance.get(
        url: widget.type == CommentTypeEnumValue.circle
            ? "community/dynamic/commentList"
            : "video/commentList",
        queryMap: {
          ...params,
          "page": _page,
          "pageSize": _pageSize,
        },
        complete: CommentModel.fromJson,
      );
      if (s is List<CommentModel> == false) {
        return IndicatorResult.fail;
      }
      commentItems.addAll(s);
      if (mounted) {
        setState(() {});
      }
      if (s.isEmpty) {
        return IndicatorResult.noMore;
      }
      return IndicatorResult.success;
    } catch (_) {
      return IndicatorResult.fail;
    }
  }

  // 添加评论
  Future addComments(String content) async {
    if (requesting) return;
    requesting = true;
    try {
      final params = widget.type == CommentTypeEnumValue.circle
          ? {"dynamicId": widget.dynamicId}
          : {"videoId": widget.videoId ?? 0};
      final s = await httpInstance.post(
          url: widget.type == CommentTypeEnumValue.circle
              ? "community/dynamic/saveComment"
              : 'video/saveComment',
          body: {
            ...params,
            "content": content,
            "topId": topModel?.commentId ?? 0,
            "parentId": selectedItem?.commentId ?? 0,
          },
          complete: CommentModel.fromJson);
      requesting = false;
      SmartDialog.showToast("评论成功,请等待审核!", alignment: Alignment.center);
      if (s is CommentModel == false) {
        reset();
        return;
      }
      if (topModel != null && selectedItem != null) {
        CommentModel some =
            commentItems.firstWhere((e) => e.commentId == topModel!.commentId);
        some.replyNum += 1;
        some.replyItems?.add(s);
      } else {
        if (commentItems.isEmpty) {
          commentItems.add(s);
        } else {
          commentItems.insert(0, s);
        }
      }
      reset();
    } catch (_) {
      requesting = false;
      reset();
    }
  }

  void reset() {
    selectedItem = null;
    topModel = null;
    controller.text = "";
    node.unfocus();
    if (mounted) {
      setState(() {});
    }
  }

  Future likeCommentAction(CommentModel m) async {
    ///点赞
    if (requesting) {
      return;
    }
    requesting = true;

    //长短视频
    final r = await Api.likeVideoComment(
        toLike: !m.isLike.value, commentId: m.commentId);
    requesting = false;
    if (r) {
      m.isLike.value = !m.isLike.value;
      if (m.isLike.value) {
        m.fakeLikes = m.fakeLikes + 1;
      } else {
        m.fakeLikes = m.fakeLikes - 1;
      }
      if (mounted) {
        setState(() {});
      }
    }
  }

  void showVipDialog() {
    showAlertDialog(
      Get.context!,
      title: "提示",
      message: '购买高级会员才可以发帖子哦！',
      leftText: '取消',
      rightText: "充值会员",
      backgroundImage: AppImagePath.app_default_dialog_bg,
      onRightButton: () => Get.toVip(),
    );
  }

  _buildCommentList() {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      sliver: commentItems.isEmpty
          ? SizedBox(
              width: Get.width,
              height: 250.w,
              child: const Center(child: NoData()),
            ).sliver
          : SliverList.builder(
              itemCount: commentItems.length,
              itemBuilder: (context, index) {
                return CommentCell(
                  type: widget.type,
                  videoId: widget.videoId,
                  dynamicId: widget.dynamicId,
                  model: commentItems[index],
                  tap: (v) {
                    /// 回复
                    if (Get.find<UserService>().isVIP == false) {
                      showVipDialog();
                      return;
                    }
                    selectedItem = v;
                    topModel = v;
                    node.requestFocus();
                    if (mounted) {
                      setState(() {});
                    }
                  },
                  tapList: (m, m1) {
                    if (Get.find<UserService>().isVIP == false) {
                      showVipDialog();
                      return;
                    }
                    //m是顶层 m1是parent
                    selectedItem = m1;
                    topModel = m;
                    if (mounted) {
                      setState(() {});
                    }
                  },
                  likeLelvel1: (m) {
                    likeCommentAction(m);
                  },
                  likeLevel2: (m, m1) {
                    likeCommentAction(m1);
                  },
                );
              },
            ),
    );
  }

  @override
  void initState() {
    super.initState();
    onRefreshComments();
    node.addListener(
      () {},
    );
  }

  ///添加评论
  void sendAction() {
    if (controller.text.isEmpty) {
      node.unfocus();
      selectedItem = null;
      topModel = null;
      controller.text = "";
      setState(() {});
      return;
    }
    addComments(controller.text);
  }

  _buildShortHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(width: 18.w, height: 18.w),
        Text("全部${widget.commentCount ?? 0}条评论",
            style: kTextStyle(COLOR.color_333333,
                fontsize: 16.w, weight: FontWeight.w500)),
        Icon(
          Icons.cancel_rounded,
          size: 18.w,
          color: COLOR.color_666666,
        ).onTap(() {
          Get.back();
        }),
      ],
    ).paddingOnly(left: 14.w, top: 18.w, right: 14.w, bottom: 8.w);
  }

  _buildBottomBox() {
    final isShort = widget.type == CommentTypeEnumValue.short;
    return Row(
      children: [
        Expanded(
          child: Container(
                  height: 35.w,
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  decoration: BoxDecoration(
                      color: const Color(0xfff3f5f8),
                      borderRadius: BorderRadius.circular(20.w)),
                  child: SizedBox(
                    height: 35.w,
                    width: double.infinity,
                    child: TextField(
                      cursorHeight: 20.w,
                      focusNode: node,
                      controller: controller,
                      enabled: Get.find<UserService>().isVIP == true,
                      textAlignVertical: TextAlignVertical.center,
                      textInputAction: TextInputAction.send,
                      onEditingComplete: () {
                        node.unfocus();
                        sendAction();
                      },
                      onSubmitted: (v) {
                        node.unfocus();
                        sendAction();
                      },
                      style: kTextStyle(isShort ? Colors.black : Colors.black),
                      cursorColor: COLOR.color_999999,
                      decoration: InputDecoration(
                        hintText: selectedItem == null
                            ? "写下你的评论..."
                            : '回复@${selectedItem!.nickName}',
                        hintStyle:
                            kTextStyle(COLOR.color_999999, fontsize: 14.w),
                        focusedBorder: InputBorder.none,
                        contentPadding: EdgeInsets.only(bottom: 10.w),
                        border: InputBorder.none,
                        labelStyle: kTextStyle(Colors.black, fontsize: 15.w),
                      ),
                    ),
                  ).marginHorizontal(4.w))
              .onTap(() {
            if (Get.find<UserService>().isVIP == false) {
              showVipDialog();
            }
          }),
        ),
        10.horizontalSpace,
        Container(
          width: 72.w,
          height: 35.w,
          decoration: BoxDecoration(
              color: COLOR.color_C74E42,
              borderRadius: BorderRadius.circular(22.w)),
          child: Center(
            child: ImageView(
              src: AppImagePath.community_comment_send,
              height: 24.w,
            ),
          ),
        ).onTap(() {
          node.unfocus();
          sendAction();
        })
        // AppBgView(
        //   width: 65.w,
        //   height: 30.w,
        //   radius: 17.5.w,
        //   backgroundColor: COLOR.themeSelectedColor,
        //   text: "发布",
        //   textColor: COLOR.white,
        //   textSize: 14.w,
        //   onTap: () {
        //     node.unfocus();
        //     sendAction();
        //   },
        // )
      ],
    ).basePaddingHorizontal;
  }

  @override
  Widget build(BuildContext context) {
    final short = widget.type == CommentTypeEnumValue.short;

    return Column(
      children: [
        if (short) _buildShortHeader(),
        Expanded(
          child: EasyRefresh.builder(
            onRefresh: onRefreshComments,
            onLoad: onLoadComments,
            controller: refreshController,
            childBuilder: (context, physics) => CustomScrollView(
              physics: physics,
              slivers: <Widget>[
                if (widget.type != CommentTypeEnumValue.short)
                  _buildCommentList(),
              ],
            ),
          ),
        ),
        SizedBox(
          height: 42.w,
          child: _buildBottomBox(),
        ),
        20.verticalSpace,
      ],
    );
  }
}
