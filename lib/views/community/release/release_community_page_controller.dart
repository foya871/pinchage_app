import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/easy_toast.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/http/service/api_service.dart';
import 'package:pinchage_app/model/classify/classify_hot_model.dart';
import 'package:pinchage_app/model/comment/comment_send_model.dart';
import 'package:pinchage_app/model/community/community_classify_model.dart';
import 'package:pinchage_app/model/community/community_model.dart';
import 'package:pinchage_app/model/community/topic_model.dart';

import '../../../model/community/community_topic_model.dart';
import '../../../model/community/postCommunity.dart';

class ReleaseCommunityPageController extends GetxController
    with GetTickerProviderStateMixin {
  // var tabs = <CommunityClassifyModel>[].obs;
  var pageType = 0.obs; // 1：视频， 2，图文

  RxBool isOpen = false.obs; // 是否打开vip开关
  RxBool isEditePrice = false.obs; // 是否输入了price

  final TextEditingController titleTextController = TextEditingController();
  final TextEditingController contentTextController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  @override
  void onInit() {
    if (Get.parameters.isNotEmpty) {
      pageType.value = int.parse(Get.parameters["pageType"] ?? '1');
    }
    super.onInit();
    initTopicData();
  }

  PostCommunityParams params = PostCommunityParams.fromJson({});
  ValueNotifier<CommunityTopicModel> topic =
      ValueNotifier(CommunityTopicModel.fromJson({}));
  RxList<CommunityTopicModel> topics = <CommunityTopicModel>[].obs;
  var topicId = 0.obs;
  ValueNotifier<CommunityTopicModel> selectTopic =
      ValueNotifier(CommunityTopicModel.fromJson({}));

  Future initTopicData() async {
    final datas = await Api.getCommunityTopic();
    if (datas != null) {
      topics.value = datas;
    }
  }

  void success(List<String> imgs) {
    params.images = imgs;
  }

  void videoSucess(Map v) {
    params.video = Video.fromJson({
      'id': v["id"],
      'playTime': v["playTime"],
      'videoUrl': v['uri'],
      'title': v['title'],
    });
  }

  Future publish() async {
    params.topic = TopicModel.fromJson(topic.value.toJson());
    if (params.title!.isEmpty) {
      EasyToast.show('标题不能为空');
      return;
    }
    if (params.topic == null) {
      EasyToast.show('专题不能为空');
      return;
    }
    if (params.images == null && pageType.value != 1) {
      EasyToast.show('请上传图片');
      return;
    }
    if (pageType.value == 1 && params.video == null) {
      EasyToast.show('请上传视频');
      return;
    }
    if ((params.price ?? 0) > 0) {
      params.dynamicMark = 2;
    } else if (isOpen.value) {
      params.dynamicMark = 1;
    } else {
      params.dynamicMark = 0;
    }
    params.dynamicType = pageType.value;
    await httpInstance.post(
        url: '/community/dynamic/release', body: params.toJson());
    EasyToast.show('发布成功');
    // ignore: use_build_context_synchronously
    Get.back();
  }

  @override
  void onClose() {
    super.onClose();
    titleTextController.dispose();
    priceController.dispose();
    contentTextController.dispose();
  }
}
