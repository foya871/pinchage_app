import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/diolog/dialog.dart';
import 'package:pinchage_app/http/api/api.dart';

class WithdrawalController extends GetxController
    with GetTickerProviderStateMixin {
  late final TabController typeController;
  late final TabController destinationController;
  final type = 0.obs;
  final destination = 0.obs;

  final types = ["人民币提现", "金币提现"];
  final destinations = ["提现到支付宝", "提现到银行卡"];

  final TextEditingController amountEditingController = TextEditingController();
  final TextEditingController nameEditingController = TextEditingController();
  final TextEditingController numEditingController = TextEditingController();

  networkForWithdrawal() async {
    final resp = await Api.withdrawal(
      accountNo: numEditingController.text,
      money: double.parse(amountEditingController.text),
      payType: destination.value + 1,
      purType: type.value + 1,
      receiptName: nameEditingController.text,
    );
    if (resp) {
      showToast("提现成功");
      Get.back();
    }
  }

  @override
  void onInit() {
    typeController = TabController(length: 2, vsync: this);
    destinationController = TabController(length: 2, vsync: this);

    typeController.addListener(() {
      type.value = typeController.index;
    });
    destinationController.addListener(() {
      destination.value = destinationController.index;
    });

    super.onInit();
  }
}
