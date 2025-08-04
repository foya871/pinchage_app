import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/diolog/dialog.dart';
import 'package:pinchage_app/model/community/community_video_model.dart';
import 'package:pinchage_app/model/discovery/luo_price_info_model.dart';
import 'package:pinchage_app/model/meet/meet_user_release_model.dart';
import 'package:tuple/tuple.dart';

import '../../../../components/easy_toast.dart';
import '../../../../http/api/api.dart';

class JoinChatPageControllder extends GetxController {
  var joinChatModel = MeetUserReleaseModel();

  @override
  void onInit() {
    super.onInit();

    // fetchReleaseCriteria();
    fetchLuoPriceInfo();
  }

  TextEditingController titleController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  TextEditingController heightController = TextEditingController();
  TextEditingController weightController = TextEditingController();
  TextEditingController cupController = TextEditingController();
  RxBool showFace = false.obs;
  TextEditingController contactController = TextEditingController();
  TextEditingController serviceTime = TextEditingController();
  RxList<String> images = <String>[].obs; //图片
  var video = CommunityVideoModel.fromJson({}).obs; //视频

  List<TextEditingController> serviceTimeController = [];

  List<Tuple3<String, TextEditingController, String>> serviceTimeList = [];
  List<Tuple3<String, bool, int>> serviceProjectList = [];
  RxString provinceName = "".obs;

  LuoPriceInfoModel? luoPriceInfo;

  fetchLuoPriceInfo() async {
    final resp = await Api.getLuoPriceInfo();
    if (resp != null) {
      luoPriceInfo = resp;

      if (resp.timePriceRange != null) {
        for (var i = 0; i < resp.timePriceRange!.length; i++) {
          serviceTimeController.add(TextEditingController());
          serviceTimeList.add(Tuple3(
              '${resp.timePriceRange![i].minutes}',
              serviceTimeController[i],
              "请输入金币额度（${resp.timePriceRange![i].startPrice}-${resp.timePriceRange![i].endPrice}）"));
        }
      }
      if (resp.extraItemPrice != null) {
        resp.extraItemPrice!.forEach((key, value) {
          serviceProjectList.add(Tuple3(key, false, value));
        });
      }
    }
    update();
  }

  void addImages(List<String> images) {
    this.images.value = images;
  }

  void addVideo(Map map) {
    video.value.id = map["id"];
    video.value.playTime = map["playTime"];
    video.value.videoUrl = map["uri"];
    video.value.title = map["title"];
  }

  Future<void> submit() async {
    if (titleController.text.isEmpty) {
      EasyToast.show("请输入标题");
      return;
    }
    if (cityController.text.isEmpty) {
      EasyToast.show("请输入城市");
      return;
    }
    if (ageController.text.isEmpty) {
      EasyToast.show("请输入年龄");
      return;
    }
    if (heightController.text.isEmpty) {
      EasyToast.show("请输入身高");
      return;
    }
    // if (weightController.text.isEmpty) {
    //   EasyToast.show("请输入体重");
    //   return;
    // }
    if (cupController.text.isEmpty) {
      EasyToast.show("请输入罩杯");
      return;
    }
    if (serviceTime.text.isEmpty) {
      EasyToast.show("请输入营业时间");
      return;
    }
    if (contactController.text.isEmpty) {
      EasyToast.show("请输入联系方式");
      return;
    }
    if (images.isEmpty) {
      EasyToast.show("请上传图片");
      return;
    }
    // if (video.value.id == null) {
    //   EasyToast.show("请上传视频");
    //   return;
    // }
    if (serviceTimeList[0].item2.text.isEmpty) {
      EasyToast.show("请选择服务时间");
      return;
    }
    joinChatModel.type = 2;
    joinChatModel.nickName = titleController.text;
    joinChatModel.cityName = cityController.text;
    joinChatModel.provinceName = provinceName.value;
    joinChatModel.age = int.parse(ageController.text);
    joinChatModel.heightNum = int.parse(heightController.text);
    joinChatModel.bust = cupController.text.toUpperCase();
    joinChatModel.showFace = showFace.value;
    joinChatModel.serviceTime = serviceTime.text;

    joinChatModel.contactDtl = contactController.text;
    joinChatModel.info = contactController.text;
    joinChatModel.price = 100;

    joinChatModel.bgImgs =
        images.map((e) => BgImg(coverImg: e, id: e, type: 0, url: e)).toList();

    joinChatModel.certVideo = CertVideo(
        id: video.value.id,
        playTime: video.value.playTime,
        url: video.value.videoUrl,
        coverImg: video.value.coverImg);

    List<Tuple2<String, String>> timePriceRange = [];

    for (var element in serviceTimeList) {
      if (element.item2.text.isNotEmpty) {
        timePriceRange.add(Tuple2(element.item1, element.item2.text));
      }
    }

    joinChatModel.serviceTags = serviceProjectList
        .where((element) => element.item2)
        .map((e) => e.item1)
        .toList();

    final result = await Api.meetUserRelease(joinChatModel, timePriceRange);
    if (result) {
      showToast("发布成功");
      Get.back();
    }
  }

  void updateServiceProject(int i) {
    serviceProjectList[i] = Tuple3(serviceProjectList[i].item1,
        !serviceProjectList[i].item2, serviceProjectList[i].item3);
    update();
  }
}
