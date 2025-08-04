import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/easy_toast.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/http/service/api_service.dart';
import 'package:pinchage_app/model/classify/classify_hot_model.dart';
import 'package:pinchage_app/model/comment/comment_send_model.dart';
import 'package:pinchage_app/model/community/community_model.dart';

import '../../../model/community/community_info_model.dart';
import '../../../routes/routes.dart';
import '../../player/views/comment_list.dart';

class CommunityDetailPageController extends GetxController
    with GetTickerProviderStateMixin {
  TextEditingController commTextController = TextEditingController();
  FocusNode focusNode = FocusNode();
  ValueNotifier<bool> showComm = ValueNotifier(false);
  ValueNotifier<String> defaultText = ValueNotifier('请输入…');
  var params = CommentSendModel.fromJson({}).obs;
  late int dynamicId;
  late CommunityModel community = CommunityModel.fromJson({});
  late List<CommunityInfoModel> communityInfoList = [];
  late List<CommunityInfoModel> communityInfoList01 = [];
  late List<CommunityInfoModel> communityInfoList02 = [];
  var pictures = <String>[];
  late int? index = 0;
  late int? type = 1;
  final GlobalKey<PlayerCommentsState> playCommentListKey = GlobalKey();

  Future getDynamicInfo() async {
    if (Get.arguments.isEmpty) {
      return;
    }

    dynamicId = Get.arguments['dynamicId'] ?? 0;
    debugPrint("dynamicId=$dynamicId");
    try {
      final s = await httpInstance.get(
          url: "community/dynamic/dynamicInfo",
          queryMap: {
            'dynamicId': dynamicId,
          },
          complete: CommunityModel.fromJson);
      if (s is CommunityModel == false) {
        return;
      }
      community = s;
      communityInfoList.clear();
      communityInfoList01.clear();
      communityInfoList02.clear();
      //
      //   if (community.contents != null) {
      //     for (int i = 0; i < community.contents!.length; i++) {
      //       switch (community.contents![i].type) {
      //         case 0:
      //           communityInfoList01.add(CommunityInfoModel.addText(
      //               0, community.contents![i].text ?? ''));
      //           communityInfoList02.add(CommunityInfoModel.addText(
      //               0, community.contents![i].text ?? ''));
      //           break;
      //
      //         case 1:
      //           if (community.contents![i].images != null) {
      //             var images = community.contents![i].images;
      //             for (int i = 0; i < images!.length; i++) {
      //               communityInfoList01
      //                   .add(CommunityInfoModel.addImage(1, images[i] ?? ''));
      //               communityInfoList02
      //                   .add(CommunityInfoModel.addImage(1, images[i] ?? ''));
      //             }
      //             pictures = images;
      //           }
      //           break;
      //
      //         case 2:
      //           communityInfoList01.add(CommunityInfoModel.addVideo(
      //               2, community.contents![i].video!));
      //           communityInfoList02.add(CommunityInfoModel.addVideo(
      //               2, community.contents![i].video!));
      //           break;
      //       }
      //     }
      //   }
      //
      //   if (community.canWatch != true) {
      //     if (communityInfoList01.length > 2) {
      //       communityInfoList01 = communityInfoList01.sublist(0, 2);
      //     }
      //
      //     for (int i = 0; i < communityInfoList01.length; i++) {
      //       if (communityInfoList01[i].type == 1 ||
      //           communityInfoList01[i].type == 2) {
      //         index = i;
      //         type = communityInfoList01[i].type ?? 0;
      //       }
      //     }
      //     communityInfoList.addAll(communityInfoList01);
      //   } else {
      //     communityInfoList.addAll(communityInfoList02);
      //   }
      update();
    } catch (_) {}
  }

  Future buyDynamic(int dynamicId) async {
    SmartDialog.showLoading();
    final resp = await Api.buyDynamic(dynamicId, payType: 1);
    if (resp) {
      community.canWatch = true;
      community.reasonType = 0;
      communityInfoList.clear();
      communityInfoList.addAll(communityInfoList02);
      EasyToast.show('购买成功');
      update();
    }
    SmartDialog.dismiss();
  }

  void toVip(BuildContext context) {
    Get.toNamed(Routes.vip);
  }

  @override
  void onInit() {
    getDynamicInfo();
    super.onInit();
    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        showComm.value = true;
      } else {
        showComm.value = false;
      }
    });
  }

  @override
  void onClose() {
    focusNode.dispose();
    commTextController.dispose();
    super.onClose();
  }

  // Future getCommunityClassify() async {
  //   final result = await Api.getCommunityClassify();
  //
  //   if (result != null) {
  //     tabs.value = result;
  //     tabController = TabController(length: tabs.length, vsync: this);
  //     update();
  //   }
  // }

  Future addReply(int dynamicId, int parentId, int topId) async {
    if (commTextController.text.isEmpty) {
      EasyToast.show('评论内容不能为空');
      return;
    }
    try {
      params.value.dynamicId = dynamicId;
      params.value.parentId = parentId;
      params.value.topId = topId;
      params.value.content = commTextController.text;
      await httpInstance.post(
        url: 'community/dynamic/saveComment',
        body: params.toJson(),
      );
      params.value = CommentSendModel.fromJson({
        'parentId': 0,
        'topId': 0,
      });
      EasyToast.show('评论成功,请等待审核!');
      // ignore: empty_catches
    } catch (e) {}
    params.value.img = null;
    commTextController.text = '';
    focusNode.unfocus();
  }
}
