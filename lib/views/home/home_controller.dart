/*
 * @Author: wangdazhuang
 * @Date: 2025-02-18 21:00:57
 * @LastEditTime: 2025-03-14 16:07:58
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /years_old_16/lib/views/home/home_controller.dart
 */

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/region_service.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/model/community/province_model.dart';
import 'package:pinchage_app/model/home/home_message.dart';
import 'package:pinchage_app/model/home/home_selected_data_model.dart';
import 'package:pinchage_app/model/meet/meet_price_range_model.dart';
import 'package:pinchage_app/model/meet/meet_type_model.dart';
import 'package:pinchage_app/model/meet/meet_user_list_model.dart';
import 'package:pinchage_app/utils/logger.dart';

class HomePageController extends GetxController
    with GetTickerProviderStateMixin {
  final isHistory = false.obs;

  final scrollController = ScrollController();

  final messages = <HomeMessage<dynamic>>[].obs;
  final selectedData = HomeSelectedDataModel().obs;

  SelectStep currentStep = SelectStep.need;

  final selectOptions = ["需要", "不需要"];
  late final List<ProvinceModel> provinceOptions;
  late final List<MeetTypeModel> types;
  late final List<MeetPriceRangeModel> prices;

  final meetUsers = <MeetUserListModel>[].obs;

  bool _isFirstEnter = true;

  @override
  void onInit() async {
    super.onInit();
    provinceOptions = await RegionService.loadProvincesWithCities();
    logger.i(provinceOptions);
    final result = await Api.fetchMeetTypes(classify: 1) ?? [];
    types = result + [MeetTypeModel(typeName: "91优选")];
    logger.i(types);
    prices = await Api.fetchMeetPriceRange() ?? [];
    logger.i(prices);
    start();
  }

  void start() {
    _addQuestion(SelectStep.need);
    _isFirstEnter = false;
  }

  void clear() {
    isHistory.value = false;
    currentStep = SelectStep.need;
    messages.value = [];
    selectedData.value.clear();
    meetUsers.value = [];
  }

  void restart() {
    clear();
    start();
  }

  // 用户选择某个选项
  void onSelect(HomeMessage message, dynamic value) async {
    if (isHistory.value) return;
    messages.add(HomeMessage(
      type: MessageType.answer,
      step: currentStep,
      content: getOptionDisplayText(value),
    ));
    scrollToBottom();
    _updateSelectedData(message, value);

    if (value is String && value == "不需要") {
      currentStep = SelectStep.noNeed;
    } else if (value is String && value == "重选") {
      currentStep = SelectStep.need;
    } else {
      currentStep = message.step.next();
    }
    if (currentStep == SelectStep.result) {
      final result = await fetchUserList(false);
      if (result) {
        currentStep = message.step.next();
      } else {
        currentStep = SelectStep.noResult;
      }
    }
    _addQuestion(currentStep);
  }

  String getOptionDisplayText(dynamic option) {
    try {
      if (option is ProvinceModel) return option.displayText;
      if (option is MeetTypeModel) return option.displayText;
      if (option is MeetPriceRangeModel) return option.displayText;
      if (option is String) return option;
    } catch (e) {
      return option.toString();
    }
    return '';
  }

  bool optionIsSelected(dynamic option) {
    if (!isHistory.value) {
      return false;
    }
    try {
      if (option is String) {
        return option == selectedData.value.need;
      }
      if (option is ProvinceModel) {
        return option.name == selectedData.value.provinceName;
      }
      if (option is MeetTypeModel) {
        return option.typeName == selectedData.value.typeName;
      }
      if (option is MeetPriceRangeModel) {
        return option.desc == selectedData.value.priceName;
      }
    } catch (e) {
      return false;
    }
    return false;
  }

  Future<bool> fetchUserList(bool viewHis) async {
    final resp = await Api.fetchMeetUserListByAIFilter(
      endPrice: selectedData.value.price?.endPrice,
      meetUserType: selectedData.value.type?.typeName,
      provinceName: selectedData.value.province?.name,
      startPrice: selectedData.value.price?.startPrice,
      viewHis: viewHis,
    );
    if (resp == null) {
      return false;
    }
    meetUsers.value = resp;
    return resp.isNotEmpty;
  }
}

extension MessageOperate on HomePageController {
  void _addQuestion(SelectStep step) {
    final title = _getTitleForStep(step);

    switch (step) {
      case SelectStep.need:
        messages.add(HomeMessage<String>(
          type: MessageType.question,
          step: step,
          content: title,
          options: ["需要", "不需要"],
        ));
        break;
      case SelectStep.province:
        messages.add(HomeMessage<ProvinceModel>(
          type: MessageType.question,
          step: step,
          content: title,
          options: provinceOptions,
        ));
        break;
      case SelectStep.type:
        messages.add(HomeMessage<MeetTypeModel>(
          type: MessageType.question,
          step: step,
          content: title,
          options: types,
        ));
        break;
      case SelectStep.price:
        messages.add(HomeMessage<MeetPriceRangeModel>(
          type: MessageType.question,
          step: step,
          content: title,
          options: prices,
        ));
        break;
      case SelectStep.ensure:
        messages.add(HomeMessage<String>(
          type: MessageType.question,
          step: step,
          content: title,
          options: ["是的", "重选"],
          selectedSnapshot: selectedData.value.copy(),
        ));
        break;
      case SelectStep.result:
        messages.add(HomeMessage<MeetTypeModel>(
          type: MessageType.question,
          step: step,
          content: title,
          options: null,
          selectedSnapshot: selectedData.value.copy(),
          usersSnapshot: meetUsers.toList(),
          usersShowAll: false.obs,
        ));
        break;
      case SelectStep.noNeed:
        messages.add(HomeMessage<String>(
          type: MessageType.question,
          step: step,
          content: title,
          options: null,
        ));
      case SelectStep.noResult:
        messages.add(HomeMessage<String>(
          type: MessageType.question,
          step: step,
          content: title,
          options: null,
        ));
    }
    scrollToBottom();
  }

  String _getTitleForStep(SelectStep step) {
    switch (step) {
      case SelectStep.need:
        return _isFirstEnter
            ? "嘿！小哥哥！寂寞了？想不想让AI给你介绍小姐姐聊聊天，解解闷？"
            : "嘿！小哥哥！这次还需要继续找小姐姐吗？";
      case SelectStep.province:
        return "小哥哥，想找哪里的小姐姐，比如:";
      case SelectStep.type:
        return "小哥哥，你喜欢什么类型的小姐姐";
      case SelectStep.price:
        return "小哥哥，这次你准备要花多少银子？";
      case SelectStep.ensure:
        return "";
      case SelectStep.result:
        return "按照你的要求，我们给你推荐了以下小姐姐～";
      case SelectStep.noNeed:
        return "好的，后续有需要请找我哦!";
      case SelectStep.noResult:
        return "非常抱歉！按照你的要求，目前还没有符合条件的小姐姐～";
    }
  }

  void _updateSelectedData(HomeMessage message, dynamic value) {
    final data = selectedData.value;
    switch (message.step) {
      case SelectStep.need:
        if (value is String) {
          data.need = value;
        }
        break;
      case SelectStep.province:
        if (value is ProvinceModel) {
          data.province = value;
        }
        break;
      case SelectStep.type:
        if (value is MeetTypeModel) {
          data.type = value;
        }
        break;
      case SelectStep.price:
        if (value is MeetPriceRangeModel) {
          data.price = value;
        }
        break;
      default:
        break;
    }
  }

  void scrollToBottom() {
    // 确保是在下一帧再滚
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }
}

extension History on HomePageController {
  void loadFromHistory({
    required String provinceName,
    required String type,
    required int startPrice,
    required int endPrice,
  }) async {
    // 1. 清空现有数据
    clear();

    isHistory.value = true;

    // 选择“需要”
    messages.add(HomeMessage<String>(
      type: MessageType.question,
      step: SelectStep.need,
      content: _getTitleForStep(SelectStep.need),
      options: selectOptions,
    ));
    selectedData.value.need = "需要";

    final selectedProvince =
        provinceOptions.firstWhereOrNull((e) => e.name == provinceName);
    if (selectedProvince != null) {
      selectedData.value.province = selectedProvince;
      // 设置并显示省份
      messages.add(HomeMessage<ProvinceModel>(
        type: MessageType.question,
        step: SelectStep.province,
        content: _getTitleForStep(SelectStep.province),
        options: provinceOptions,
        selectedSnapshot: selectedData.value.copy(),
      ));
    }

    final selectedType = types.firstWhereOrNull((e) => e.typeName == type);
    if (selectedType != null) {
      selectedData.value.type = selectedType;
      // 设置并显示类型
      messages.add(HomeMessage<MeetTypeModel>(
        type: MessageType.question,
        step: SelectStep.type,
        content: _getTitleForStep(SelectStep.type),
        options: types,
        selectedSnapshot: selectedData.value.copy(),
      ));
    }

    final selectedPrice = prices.firstWhereOrNull((e) {
      return e.startPrice == startPrice && e.endPrice == endPrice;
    });
    if (selectedPrice != null) {
      selectedData.value.price = selectedPrice;
      // 设置并显示价格
      messages.add(HomeMessage<MeetPriceRangeModel>(
        type: MessageType.question,
        step: SelectStep.price,
        content: _getTitleForStep(SelectStep.price),
        options: prices,
        selectedSnapshot: selectedData.value.copy(),
      ));
    }

    // 请求结果
    final hasResult = await fetchUserList(true);
    if (hasResult) {
      messages.add(HomeMessage<MeetTypeModel>(
        type: MessageType.question,
        step: SelectStep.result,
        content: _getTitleForStep(SelectStep.result),
        selectedSnapshot: selectedData.value.copy(),
        usersSnapshot: meetUsers.toList(),
      ));
      currentStep = SelectStep.result;
    } else {
      messages.add(HomeMessage<String>(
        type: MessageType.question,
        step: SelectStep.noResult,
        content: _getTitleForStep(SelectStep.noResult),
      ));
      currentStep = SelectStep.noResult;
    }
    scrollToBottom();
  }
}
