import 'package:get/get.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/model/meet/meet_config_mode.dart';

class CertificationController extends GetxController {
  late final int type;

  final configs = <MeetConfigModel>[].obs;

  String get title {
    switch (type) {
      case 1:
        return "经纪人认证";
      case 2:
        return "个人认证";
      case 3:
        return "城市代理认证";
    }
    return "";
  }

  String get desc {
    switch (type) {
      case 1:
        return """
1.经济人拥有专属的聊天通道，能直接与客人进行私信沟通
2.资源会在雅间区域展示
3.认证之后将获得流量支持，包括周期性置顶/广告展示/活动派单等，让你不用愁没有客户的焦虑
""";
      case 2:
        return """
1.个人是官方认证的单飞楼凤或兼职外围
2.通过认证后拥有认证专区的专属曝光通道，享受平台用户预约权益
3.平台会给予更多流量扶持，专属置顶位置
""";
      case 3:
        return """
1.城市代理拥有专属的聊天通道，能直接与客人进行私信沟通
2.资源会在91品尝-赔付专区展示
3.发布资源只接受你当前所认证的城市代理资源，其它城市资源不予通过
4.招募城市代理专员，线下考察收集好玩的水疗会所/站街资源/楼凤女郎等。用户解锁金币可获得50%分成，前期平台会进行流量扶持
""";
    }
    return "";
  }

  fetchConfig() async {
    configs.value = await Api.getCommonConfig() ?? [];
  }

  RxString? get downloadUrl {
    final config = configs.firstWhereOrNull((e) => e.type == 1);
    return RxString(config?.text ?? "");
  }

  RxString? get account {
    final config = configs.firstWhereOrNull((e) => e.type == 2);
    return RxString(config?.text ?? "");
  }

  @override
  void onInit() {
    super.onInit();
    type = Get.arguments;
    fetchConfig();
  }
}
