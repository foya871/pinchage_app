import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/app_bar/app_bar_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/app_bar/app_bar_view.dart';
import 'package:pinchage_app/components/base_refresh/base_refresh_widget.dart';
import 'package:pinchage_app/components/no_more/no_data_scroll_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/model/mine/fans_follower_model.dart';
import 'package:pinchage_app/model/mine/official_community_model.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/ad_jump.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/mine/my_unlock/views/unlock_friends_cell.dart'
    show UnLockFriendsCell;
import '../../../discovery/pin_cha/tea_friends_cell.dart' show TeaCellType;
import '../controllers/my_unlock_page_controller.dart';

class MyUnlockPage extends StatefulWidget {
  const MyUnlockPage({super.key});

  @override
  _MyUnlockPageState createState() => _MyUnlockPageState();
}

class _MyUnlockPageState extends State<MyUnlockPage> {
  final controller = Get.find<MyUnlockPageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: AppBarView(
        title: Obx(() => TextView(
              text: controller.title.value,
              color: COLOR.color_333333,
              fontSize: 16.w,
              fontWeight: FontWeight.w600,
            )),
      ),
      body: _bodyViews(),
    );
  }

  Widget _bodyViews() {
    return BaseRefreshWidget(
      controller,
      refreshOnStart: false,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        child: Obx(
          () {
            return controller.list.isNotEmpty
                ? ListView.builder(
                    padding: EdgeInsets.only(top: 10.w),
                    itemCount: controller.list.length,
                    itemBuilder: (context, index) {
                      return UnLockFriendsCell(
                        model: controller.list[index],
                      );
                    },
                  )
                : const NoDataScrollView();
          },
        ),
      ),
    );
  }
}
