import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/app_bg_view.dart';
import 'package:pinchage_app/components/easy_button.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';

class SharePage extends StatelessWidget {
  const SharePage({super.key});

  AppBar _buildAppBar() {
    return AppBar(
      title: const TextView(text: "分享资源赚大钱"),
      backgroundColor: Colors.transparent,
    );
  }

  Widget _buildDesc() {
    const text = """
1.成为年卡会员以上发布帖子，与用户分享资源
2.用户解锁茶帖，获得50%金币收益，收益暂时冻结
（发布的帖子如被用户投诉，经工作人员核实有违规
现象，金币将退回用户，帖子下架积分扣除处理）
3.7日内帖子无投诉金币解冻到账
""";
    return AppBgView(
      border: Border.all(color: COLOR.color_636363),
      borderRadius: BorderRadius.circular(8.w),
      padding: EdgeInsets.only(
        top: 17.w,
        left: 10.w,
        right: 13.w,
        bottom: 10.w,
      ),
      child: TextView(
        text: text,
        style: TextStyle(
          color: COLOR.color_333333,
          fontSize: 14.w,
          height: 2,
        ),
      ),
    );
  }

  Widget _buildUserItem(String path, String name) {
    return SizedBox(
      width: 90.w,
      height: 91.w,
      child: Column(
        children: [
          ImageView(
            src: path,
            width: 60.w,
            height: 60.w,
            borderRadius: BorderRadius.circular(60.w / 2),
          ),
          SizedBox(height: 11.w),
          TextView(
            text: name,
            color: COLOR.color_333333,
            fontSize: 14.w,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          )
        ],
      ),
    );
  }

  Widget _buildUsers() {
    final imagePath = [
      AppImagePath.promotion_avatar_1,
      AppImagePath.promotion_avatar_2,
      AppImagePath.promotion_avatar_3,
      AppImagePath.promotion_avatar_4,
    ];

    final names = ["背影侠客", "时尚光头大姐", "长卷大黑哥", "黄毛卷发绿"];

    return SizedBox(
      height: 91.w,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: imagePath.length,
        itemBuilder: (context, index) {
          return _buildUserItem(imagePath[index], names[index]);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBgView(
        imagePath: AppImagePath.promotion_share_back,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAppBar(),
            _buildDesc(),
            20.w.verticalSpaceFromWidth,
            TextView(
              text: "他门已经在赚钱啦！",
              color: Colors.black,
              fontSize: 16.w,
              fontWeight: FontWeight.w500,
            ),
            15.w.verticalSpaceFromWidth,
            _buildUsers(),
            63.w.verticalSpaceFromWidth,
            Align(
              alignment: Alignment.center,
              child: EasyButton(
                "成为会员，立即分享赚钱",
                backgroundColor: COLOR.color_FFB284,
                width: 298.w,
                height: 48.w,
                borderRadius: BorderRadius.circular(48.w / 2),
                textStyle: TextStyle(
                  color: COLOR.color_BB4200,
                  fontSize: 15.w,
                  fontWeight: FontWeight.w500,
                ),
                onTap: () {
                  Get.toNamed(Routes.vip);
                },
              ),
            )
          ],
        ).paddingHorizontal(16.w),
      ),
    );
  }
}
