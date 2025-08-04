import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/image_upload/image_upload.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/mine/edit_userinfo/controller/edit_userinfo_controller.dart';
import '../../../utils/color.dart';
import 'edit_user_head_page.dart';

///编辑资料
class EditUserInfoPage extends GetView<EditUserInfoController> {
  const EditUserInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: COLOR.white,
          appBar: AppBar(
            leading: Icon(
              Icons.arrow_back_ios,
              color: COLOR.color_333333,
              size: 20.r,
            ).onTap(() => Get.back()),
            iconTheme: const IconThemeData(color: Colors.white),
            title: Text("修改资料",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: COLOR.color_333333,
                  fontSize: 16.w,
                  fontWeight: FontWeight.w500,
                )),
            centerTitle: true,
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Divider(color: Colors.grey.withAlpha(0x1F),),
              const EditUserHeadPage(),
              SizedBox(height: 31.w),
              Container(
                width: double.infinity,
                alignment: Alignment.centerLeft,
                padding: EdgeInsets.only(left: 14.w, right: 14),
                child: Row(
                  children: [
                    Text(
                      "昵称",
                      style: TextStyle(
                        fontSize: 14.w,
                        color: COLOR.color_333333,
                      ),
                    ).marginOnly(right: 16.w),
                    Expanded(
                      child: TextField(
                        controller: controller.nameController,
                        focusNode: controller.nameNode,
                        textAlign: TextAlign.end,
                        style: TextStyle(
                          fontSize: 13.w,
                          color: COLOR.color_333333,
                        ),

                        decoration: InputDecoration(
                          hintText: "用户名最多8个字",
                          hintStyle: TextStyle(
                            fontSize: 13.w,
                            color: COLOR.hexColor('#666666'),
                          ),
                          // enabledBorder: UnderlineInputBorder(
                          //   borderSide: BorderSide(
                          //     color: COLOR.hexColor('#d3d4dc'),
                          //   ),
                          // ),
                          // focusedBorder: UnderlineInputBorder(
                          //   borderSide: BorderSide(
                          //     color: COLOR.hexColor('#d3d4dc'),
                          //   ),
                          // ),
                          border: InputBorder.none,

                          disabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: COLOR.hexColor('#d3d4dc'),
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(left: 55.w,right: 12.w),
                child: Divider(
                  height: 0.5,
                  color: COLOR.color_999999.withAlpha(0x2F),
                ),
              ),

              Container(
                width: double.infinity,
                height: 58.w,
                alignment: Alignment.centerLeft,
                padding: EdgeInsets.only(left: 14.w, right: 14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "账号",
                      style: TextStyle(
                        fontSize: 14.w,
                        color: COLOR.color_333333,
                      ),
                    ).marginOnly(right: 16.w),
                    Row(
                      children: [
                        Text(
                          "绑定账号",
                          style: TextStyle(
                            fontSize: 14.w,
                            color: COLOR.color_999999,
                          ),
                        ).marginOnly(right: 2.w),
                        Icon(
                          Icons.keyboard_arrow_right_rounded,
                          color: COLOR.color_999999,
                          size: 22.w,
                        )

                      ],
                    )

                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(left: 55.w,right: 12.w),
                child: Divider(
                  height: 0.5,
                  color: COLOR.color_999999.withAlpha(0x2F),
                ),
              ),
              Spacer(),

             Row(
               mainAxisAlignment: MainAxisAlignment.center,
               children: [
                 Text(
                   "温馨提示：个人信息一个只能修改一次",
                   style: TextStyle(
                     fontSize: 14.w,
                     color: COLOR.color_999999,
                   ),
                 ).marginOnly(bottom: 16.w),
               ],
             ),

              Container(
                height:44.w ,
                margin: EdgeInsets.symmetric(horizontal: 16.w),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Color(0xFFc74e42),
                  borderRadius: BorderRadius.circular(44.w),
                ),
                child:   Text(
                  "保存",
                  style: TextStyle(
                    fontSize: 14.w,
                    color: COLOR.white,
                  ),
                ),
              ).onOpaqueTap(() {
                controller.onClick("确认");
              }),
              24.verticalSpace,
            ],
          ),
        ),
      ],
    );
  }
}
