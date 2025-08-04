import 'package:get/get.dart';

import '../../routes/routes.dart';
import '../popup/dialog/base_confirm_dialog.dart';

class BuyFailDialog extends BaseConfirmDialog {
  BuyFailDialog()
      : super(
          titleText: '提示',
          descText: '金币余额不足哦，请充值',
          cancelText: '取消',
          confirmText: '充值金币',
          onConfirm: Get.toWallet,
        );
}
