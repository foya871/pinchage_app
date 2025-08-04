import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:pinchage_app/components/easy_toast.dart';

import '../../../../../http/api/api.dart';
import '../private_custom_controller.dart';

class PrivateReleaseController extends GetxController {
  final titleController = TextEditingController();
  final cityController = TextEditingController();
  final addressController = TextEditingController();
  final budgetController = TextEditingController();
  final contactController = TextEditingController();
  final descriptionController = TextEditingController();
  final amountController = TextEditingController();

  final titleFocusNode = FocusNode();
  final cityFocusNode = FocusNode();
  final addressFocusNode = FocusNode();
  final budgetFocusNode = FocusNode();
  final contactFocusNode = FocusNode();
  final descriptionFocusNode = FocusNode();
  final amountFocusNode = FocusNode();

  String city = '';
  String province = '';
  String type = '';
  int privateType = 0;

  final typeList = ['楼凤', '外围', '兼职', '包养', '会所', '男同'];

  /// 提交
  void submit() {
    if (titleController.text.isEmpty) {
      EasyToast.show('请输入标题');
      return;
    }
    if (cityController.text.isEmpty) {
      EasyToast.show('请选择城市');
      return;
    }
    if (addressController.text.isEmpty) {
      EasyToast.show('请输入详细地址');
      return;
    }
    if (budgetController.text.isEmpty) {
      EasyToast.show('请输入消费预算');
      return;
    }
    if (type.isEmpty) {
      EasyToast.show('请选择类型');
      return;
    }
    if (contactController.text.isEmpty) {
      EasyToast.show('请输入联系方式');
      return;
    }
    if (descriptionController.text.isEmpty) {
      EasyToast.show('请输入具体说明');
      return;
    }
    if (amountController.text.isEmpty) {
      EasyToast.show('请输入预约金额');
      return;
    } else {
      if (int.parse(amountController.text) < 100) {
        EasyToast.show('预约金额不能小于100');
        return;
      }
    }
    SmartDialog.showLoading(msg: '提交中');
    Api.privatePostOrder(
            privateType: privateType,
            title: titleController.text,
            address: addressController.text,
            city: city,
            province: province,
            consumption: budgetController.text,
            information: contactController.text,
            instructions: descriptionController.text,
            price: int.parse(amountController.text))
        .then((value) {
      SmartDialog.dismiss();
      if (value) {
        EasyToast.show('发布成功');
        Get.find<PrivateCustomController>().pagingController.refresh();
        Get.back();
      } else {
        EasyToast.show('发布失败');
      }
    });
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  @override
  void onClose() {
    titleController.dispose();
    cityController.dispose();
    addressController.dispose();
    budgetController.dispose();
    contactController.dispose();
    descriptionController.dispose();
    amountController.dispose();
    titleFocusNode.dispose();
    cityFocusNode.dispose();
    addressFocusNode.dispose();
    budgetFocusNode.dispose();
    contactFocusNode.dispose();
    descriptionFocusNode.dispose();
    amountFocusNode.dispose();
    super.onClose();
  }
}
