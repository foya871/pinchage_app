import 'package:easy_rich_text/easy_rich_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/app_bg_view.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/model/home/home_message.dart';
import 'package:pinchage_app/model/meet/meet_user_list_model.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/services/user_service.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/home/home_controller.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final HomePageController controller = Get.find();

  _buildAppBar(BuildContext context) {
    return AppBar(
      leading: IconButton(
        onPressed: () {
          Get.toNamed(Routes.records);
        },
        icon: ImageView(
          src: AppImagePath.home_record,
          width: 24.w,
          height: 24.w,
        ),
      ),
      actions: [
        ImageView(
          src: AppImagePath.home_add,
          width: 24.w,
          height: 24.w,
        ).onOpaqueTap(() {
          controller.restart();
        }),
        16.w.horizontalSpace
      ],
      flexibleSpace: ImageView(
        src: AppImagePath.app_default_nav_back,
        fit: BoxFit.fill,
        height: Get.statusBarHeight / Get.pixelRatio + kToolbarHeight,
      ),
      title: ImageView(
        src: AppImagePath.home_nav_title,
        width: 84.w,
        height: 32.w,
        fit: BoxFit.contain,
      ),
    );
  }

  _buildAnswerMessage(HomeMessage message) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        decoration: BoxDecoration(
          color: COLOR.color_C74E42,
          borderRadius: BorderRadius.circular(
            12.w,
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.w),
        constraints: BoxConstraints(
          minHeight: 34.w,
          maxWidth: 276.w,
        ),
        child: TextView(
          text: message.content,
          color: Colors.white,
          fontSize: 13.w,
        ),
      ),
    );
  }

  Widget _buildQuestionMessage(HomeMessage message) {
    final UserService userService = Get.find();
    return Container(
      constraints: BoxConstraints(maxWidth: 230.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          ImageView(
            src: userService.user.logo ?? "",
            width: 36.w,
            height: 36.w,
            borderRadius: BorderRadius.circular(36.w / 2),
          ),
          10.horizontalSpace,
          Obx(() {
            final _ = message.usersShowAll.value;
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              spacing: 8.w,
              children: [
                message.step == SelectStep.ensure
                    ? _buildRichTextContent(message)
                    : _buildTextContent(message.content),
                if (message.options != null) _buildOptions(message: message),
                if (message.step == SelectStep.result)
                  ...(message.usersShowAll.value
                          ? message.usersSnapshot ?? []
                          : (message.usersSnapshot ?? []).take(2))
                      .map(
                    (e) {
                      return _buildMeetUser(e);
                    },
                  ),
                if (message.step == SelectStep.result &&
                    controller.meetUsers.length > 2)
                  ImageView(
                    src: message.usersShowAll.value
                        ? AppImagePath.home_meet_user_close
                        : AppImagePath.home_meet_user_open,
                    width: 93.w,
                    height: 18.w,
                  ).onOpaqueTap(
                    () {
                      message.usersShowAll.value = !message.usersShowAll.value;
                      if (message.usersShowAll.value) {
                        controller.scrollToBottom();
                      }
                    },
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildTextContent(String content) {
    return Container(
      decoration: BoxDecoration(
        color: COLOR.color_F2ECE7,
        borderRadius: BorderRadius.circular(
          12.w,
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.w),
      constraints: BoxConstraints(
        minHeight: 34.w,
        maxWidth: 230.w,
      ),
      child: TextView(
        text: content,
        color: COLOR.color_333333,
        fontSize: 13.w,
      ),
    );
  }

  Widget _buildRichTextContent(HomeMessage message) {
    final selected = message.selectedSnapshot ?? controller.selectedData.value;
    final summary =
        "本次小哥哥的预算是 (${selected.priceName})，想在 (${selected.provinceName}) 找个 (${selected.typeName}) 的小姐姐对吧？";
    final richTexts = [
      "(${selected.priceName})",
      "(${selected.provinceName})",
      "(${selected.typeName})",
    ];
    return Container(
      decoration: BoxDecoration(
        color: COLOR.color_F2ECE7,
        borderRadius: BorderRadius.circular(
          12.w,
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.w),
      constraints: BoxConstraints(
        minHeight: 34.w,
        maxWidth: 230.w,
      ),
      child: EasyRichText(
        defaultStyle: TextStyle(
          color: COLOR.color_333333,
          fontSize: 13.w,
        ),
        summary,
        patternList: richTexts.map((element) {
          return EasyRichTextPattern(
            targetString: element,
            hasSpecialCharacters: true,
            style: const TextStyle(
              color: COLOR.color_C74E42,
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildOption(
      {required String element, double? width, bool isSelected = false}) {
    return IntrinsicWidth(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        decoration: BoxDecoration(
            color: isSelected ? COLOR.color_C74E42 : COLOR.color_F2ECE7,
            borderRadius: BorderRadius.circular(
              12.w,
            )),
        alignment: Alignment.center,
        height: 32.w,
        width: width,
        child: TextView(
          text: element,
          color: isSelected ? Colors.white : COLOR.color_C74E42,
          fontSize: 13.w,
        ),
      ),
    );
  }

  int? _getOptionColumn(SelectStep setp) {
    switch (setp) {
      case SelectStep.need:
        return 2;
      case SelectStep.province:
        return 4;
      case SelectStep.type:
        return 2;
      case SelectStep.price:
        return 3;
      case SelectStep.ensure:
        return 2;
      case SelectStep.result:
        return null;
      case SelectStep.noNeed:
        return null;
      case SelectStep.noResult:
        return null;
    }
  }

  _buildOptions({required HomeMessage message}) {
    final columnCount = _getOptionColumn(message.step);
    final width = 230.w;
    final spacing = 5.w;
    final itemWidth = columnCount == null
        ? null
        : ((width - (columnCount - 1) * spacing) / columnCount);
    return SizedBox(
      width: width,
      child: Wrap(
        alignment: WrapAlignment.start,
        spacing: spacing,
        runSpacing: spacing,
        direction: Axis.horizontal,
        children: message.options!.map((element) {
          return _buildOption(
            element: controller.getOptionDisplayText(element),
            width: itemWidth,
            isSelected: controller.optionIsSelected(element),
          ).onOpaqueTap(() {
            controller.onSelect(message, element);
          });
        }).toList(),
      ),
    );
  }

  Widget _buildMeetUser(MeetUserListModel user) {
    String priceString = "";
    if (user.price != null) {
      priceString += "${user.price}/P";
    }
    if (user.nightPrice != null) {
      priceString += " ${user.nightPrice}/包夜";
    }
    if (user.monthPrice != null) {
      priceString += " ${user.monthPrice}/包月";
    }
    String serviceTags = "";
    if (user.serviceTags != null) {
      serviceTags = user.serviceTags!.join(",");
    }

    return AppBgView(
      width: 230.w,
      height: 93.w,
      imagePath: AppImagePath.home_meet_user_back,
      fit: BoxFit.fill,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Row(
        children: [
          ImageView(
            src: user.logo ?? "",
            width: 72.w,
            height: 72.w,
            borderRadius: BorderRadius.circular(72.w / 2),
          ),
          6.horizontalSpace,
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextView(
                  text: user.nickName ?? "",
                  color: COLOR.color_C74E42,
                  fontSize: 13.w,
                ),
                TextView(
                  text: "类型：${user.meetUserType}",
                  color: COLOR.color_666666,
                  fontSize: 11.w,
                ),
                Row(
                  children: [
                    TextView(
                      text: "价格：",
                      color: COLOR.color_666666,
                      fontSize: 11.w,
                    ),
                    Expanded(
                      child: TextView(
                        text: priceString,
                        color: COLOR.color_C74E42,
                        fontSize: 11.w,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                TextView(
                  text: "服务项目：$serviceTags",
                  color: COLOR.color_666666,
                  fontSize: 11.w,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          )
        ],
      ),
      onTap: () {
        Get.toMeetGirlUserDetail(meetUserId: user.meetUserId ?? 0);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: Obx(() {
        return ListView.separated(
          controller: controller.scrollController,
          padding: EdgeInsets.symmetric(
            vertical: 22.w,
            horizontal: 16.w,
          ),
          itemBuilder: (context, index) {
            final message = controller.messages[index];
            if (message.type == MessageType.question) {
              return _buildQuestionMessage(message);
            } else {
              return _buildAnswerMessage(message);
            }
          },
          itemCount: controller.messages.length,
          separatorBuilder: (BuildContext context, int index) {
            return 17.verticalSpace;
          },
        );
      }),
    );
  }
}
