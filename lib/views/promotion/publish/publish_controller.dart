import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/diolog/dialog.dart';
import 'package:pinchage_app/components/diolog/loading/loading_view.dart';
import 'package:pinchage_app/components/easy_toast.dart';
import 'package:pinchage_app/components/region_service.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/model/community/city_model.dart';
import 'package:pinchage_app/model/community/province_model.dart';
import 'package:pinchage_app/model/discovery/filter_critera_model.dart';
import 'package:pinchage_app/model/meet/meet_type_model.dart';
import 'package:pinchage_app/model/meet/meet_user_release_model.dart';
import 'package:pinchage_app/model/meet/price_criteria_model.dart';
import 'package:pinchage_app/services/user_service.dart';

class PublishController extends GetxController {
  late final bool isMerchant;
  late final bool needMeetUserType;
  late final bool needUnlockGold;

  var publishModel = MeetUserReleaseModel();

  final Rx<MeetTypeModel?> selectedType = Rx(null);
  final selectedServiceTags = <UserTags>[].obs;
  final Rx<ProvinceModel?> selectedProvince = Rx(null);
  final Rx<CityModel?> selectedCity = Rx(null);
  final RxString selectedPrice = ''.obs;
  final RxString selectedNightPrice = ''.obs;

  final imagePaths = <String>[].obs;

  final videoPath = "".obs;

  late final basicPublishValues = [
    PublishModel(key: FieldKey.nickName, placeholder: '请输入标题（20字以内）'),
    PublishModel(key: FieldKey.city, placeholder: '请选择城市'),
    if (needMeetUserType)
      PublishModel(key: FieldKey.type, placeholder: '请选择发布类型'),
    PublishModel(key: FieldKey.serviceTags, placeholder: '请选择服务项目'),
    PublishModel(
        key: FieldKey.serviceTime, placeholder: '请输入营业时间（例:早上11点-晚上11点）'),
    PublishModel(key: FieldKey.consumption, placeholder: '消费情况'),
  ];

  late final importantPublishValues = [
    PublishModel(
        key: FieldKey.contactDtl, placeholder: '请输入联系方式（例:微信12345678）'),
    PublishModel(key: FieldKey.address, placeholder: '详细地址（例:深圳市福田区皇岗村302A）'),
    if (needUnlockGold)
      PublishModel(
        key: FieldKey.unlockGold,
        placeholder: '请设置解锁金额',
        inputType: TextInputType.number,
      ),
  ];

  late final merchantPublishValues = [
    PublishModel(key: FieldKey.nickName, placeholder: '请输入标题（20字以内）'),
    PublishModel(key: FieldKey.city, placeholder: '请输入城市'),
    if (needMeetUserType)
      PublishModel(key: FieldKey.type, placeholder: '请选择发布类型'),
    PublishModel(key: FieldKey.serviceTags, placeholder: '请输入服务项目'),
    PublishModel(
        key: FieldKey.serviceTime, placeholder: '请输入营业时间（例:早上11点-晚上11点）'),
    PublishModel(key: FieldKey.consumption, placeholder: '消费情况'),
    PublishModel(
      key: FieldKey.age,
      placeholder: '请输入年龄（例:25岁）',
      inputType: TextInputType.number,
    ),
    PublishModel(
      key: FieldKey.heightNum,
      placeholder: '请输入身高（例:170cm）',
      inputType: TextInputType.number,
    ),
    PublishModel(
      key: FieldKey.bust,
      placeholder: '请输入罩杯（例:D罩杯）',
    ),
  ];

  List<PublishModel> get inputList {
    return isMerchant
        ? [...merchantPublishValues, ...importantPublishValues]
        : [...basicPublishValues, ...importantPublishValues];
  }

  List<ProvinceModel> provinces = [];
  List<MeetTypeModel> types = [];
  List<UserTags> services = [];
  final price = <PriceCriteriaModel>[].obs;
  List<PriceCriteriaModel> nightPrice = [];

  updateText(FieldKey key, String text) {
    final item = inputList.firstWhereOrNull((e) => e.key == key);
    if (item != null) {
      item.text.value = text;
    }
  }

  publish() async {
    final result = verifyData();
    if (!result) return;

    for (var element in inputList) {
      switch (element.key) {
        case FieldKey.nickName:
          publishModel.nickName = element.text.value;
        case FieldKey.city:
          publishModel.cityName = selectedCity.value?.name ?? "";
          publishModel.provinceName = selectedProvince.value?.name ?? "";
        case FieldKey.type:
          publishModel.meetUserType = selectedType.value?.typeName ?? '';
        case FieldKey.serviceTags:
          publishModel.serviceTags =
              selectedServiceTags.map((e) => e.tagName ?? "").toList();
        case FieldKey.serviceTime:
          publishModel.serviceTime = element.text.value;
        case FieldKey.consumption:
          publishModel.price = int.tryParse(selectedPrice.value);
          publishModel.nightPrice = int.tryParse(selectedNightPrice.value);
        case FieldKey.contactDtl:
          publishModel.contactDtl = element.text.value;
        case FieldKey.address:
          publishModel.address = element.text.value;
        case FieldKey.age:
          publishModel.age = int.tryParse(element.text.value);
        case FieldKey.heightNum:
          publishModel.heightNum = int.tryParse(element.text.value);
        case FieldKey.bust:
          publishModel.bust = element.text.value;
        case FieldKey.unlockGold:
          publishModel.unlockGold = int.tryParse(element.text.value);
      }
    }

    List<BgImg> bgImgs = [];
    for (var path in imagePaths) {
      bgImgs.add(BgImg(type: 0, url: path));
    }
    publishModel.bgImgs = bgImgs;

    if (videoPath.value.isNotEmpty) {
      publishModel.certVideo = CertVideo(url: videoPath.value, type: 1);
    }

    await _networkForPublish();
  }

  bool verifyData() {
    String tip = '';

    if (publishModel.info == null || publishModel.info!.isEmpty) {
      tip = '请输入妹子服务特点';
    }

    if (imagePaths.isEmpty) {
      tip = '请上传图片';
    }

    for (var element in inputList.reversed) {
      switch (element.key) {
        case FieldKey.consumption:
          if (selectedPrice.value.isEmpty) tip = '请输入单次消费金额';
        default:
          if (element.text.value.isEmpty) tip = element.placeholder;
      }
    }

    if (tip.isNotEmpty) {
      EasyToast.show(tip);
      return false;
    }
    return true;
  }

  _networkForPublish() async {
    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.meetUserRelease(publishModel, []);
        });
    if (result) {
      showToast("发布成功");
      Get.back();
    }
  }

  _fetchReleaseCriteria() async {
    final resp = await Api.getReleaseCriteria();
    services = resp?.server ?? [];
    price.value = resp?.price ?? [];
    nightPrice = resp?.nightPrice ?? [];
  }

  @override
  void onInit() async {
    super.onInit();
    final type = Get.arguments;
    isMerchant = type == 1 || type == 3;
    needMeetUserType = type != 1 && type != 2;
    needUnlockGold = type == 0;
    provinces = await RegionService.loadProvincesWithCities();
    final isCityDelegate = Get.find<UserService>().user.broker == 3;
    types = await Api.fetchMeetTypes(classify: isCityDelegate ? 3 : 1) ?? [];
    await _fetchReleaseCriteria();
  }
}

enum FieldKey {
  nickName,
  city,
  type,
  serviceTags,
  serviceTime,
  consumption,
  contactDtl,
  address,
  age,
  heightNum,
  bust,
  unlockGold,
}

class PublishModel {
  final FieldKey key;
  final text = "".obs;
  final String placeholder;
  final TextInputType inputType;
  PublishModel({
    required this.key,
    required this.placeholder,
    this.inputType = TextInputType.text,
  });
}
