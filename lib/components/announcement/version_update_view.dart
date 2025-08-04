import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/model/advertisements/app_update.dart';
import 'package:pinchage_app/utils/ad_jump.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../generate/app_image_path.dart';
import '../../utils/color.dart';
import '../../utils/context_link.dart';

class VersionUpdateView extends StatelessWidget {
  final AppUpdateModel model;
  final VoidCallback? dismiss;
  final String? androidApk;
  const VersionUpdateView({
    super.key,
    required this.model,
    this.dismiss,
    this.androidApk,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300.w,
      height: 346.w,
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage(AppImagePath.ann_notice_bg), fit: BoxFit.fill)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          23.verticalSpaceFromWidth,
          Image.asset(AppImagePath.ann_version_head,
              width: 200.w, height: 24.w),
          20.verticalSpaceFromWidth,
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 31.w),
              child: SingleChildScrollView(
                child: Text.rich(
                    TextSpan(
                        children: contextLink(
                            model.info ?? '',
                            TextStyle(
                                color: COLOR.playerThemColor,
                                fontSize: 13.w,
                                fontWeight: FontWeight.bold))),
                    style: TextStyle(
                      color: const Color(0xff9d2933),
                      fontSize: 13.w,
                    )),
              ),
            ),
          ),
          10.verticalSpaceFromWidth,
          Container(
            width: 180.w,
            height: 40.w,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImagePath.ann_btn_bg),
              ),
            ),
            child: TextView(
              text: '立即更新',
              color: Colors.white,
              fontSize: 16.w,
              fontWeight: FontWeight.w500,
            ),
          ).onTap(() {
            final force = model.isForceUpdate == true;
            if (model.link?.isNotEmpty == true) {
              jumpExternalAddress(model.link!, null);
            }
            if (!force) dismiss?.call();
          }),
          12.verticalSpaceFromWidth,
        ],
      ),
    );
  }
}
