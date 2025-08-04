import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../components/app_bg_view.dart';
import '../../generate/app_image_path.dart';
import '../../utils/color.dart';

class SearchViewCommonHeader extends StatelessWidget {
  final TextEditingController editingController;
  final Function() onSearch;

  const SearchViewCommonHeader(
      {super.key, required this.editingController, required this.onSearch});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: AppBgView(
            height: 32.w,
            backgroundColor: COLOR.color_999999.withOpacity(0.1),
            radius: 16.w,
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Flex(
              direction: Axis.horizontal,
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  AppImagePath.search_ic_search,
                  width: 16.w,
                  height: 16.w,
                ),
                8.horizontalSpace,
                Expanded(
                    child: TextField(
                  style: TextStyle(color: COLOR.color_333333, fontSize: 14.w),
                  controller: editingController,
                  cursorColor: COLOR.color_CF5140,
                  decoration: InputDecoration(
                    isCollapsed: true,
                    hintText: "输入你想要搜索的关键字",
                    hintStyle:
                        TextStyle(color: COLOR.color_999999, fontSize: 14.w),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                ))
              ],
            ),
          ),
        ),
        10.horizontalSpace,
        AppBgView(
          text: '搜索',
          textSize: 16.sp,
          textColor: COLOR.color_333333,
          onTap: () {
            FocusManager.instance.primaryFocus?.unfocus();
            onSearch.call();
          },
        ),
        14.horizontalSpace,
      ],
    );
  }
}
