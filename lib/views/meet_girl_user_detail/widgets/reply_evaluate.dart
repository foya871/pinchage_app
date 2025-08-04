import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/utils/utils.dart';

import '../controller.dart';

class ReplyEvaluateWidget extends GetView<MeetGirlUserDetailController> {
  ReplyEvaluateWidget(
      {super.key,
      required this.meetUserId,
      required this.replyName,
      required this.topId})
      : controllerTag = Utils.generateUniqueString(meetUserId.toString());

  final int meetUserId;

  final String controllerTag;

  final String replyName;

  final String topId;

  final TextEditingController _contentController = TextEditingController();

  @override
  String? get tag => controllerTag;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      // padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.w),
      padding:
          EdgeInsets.only(left: 16.w, right: 16.w, top: 16.w, bottom: 26.w),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 0.w),
              decoration: BoxDecoration(
                color: const Color(0xffdbdbdb).withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(8.w),
              ),
              child: TextField(
                controller: _contentController,
                autofocus: true,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  prefix: Text(
                    '回复: $replyName ',
                    style: TextStyle(
                        fontSize: 14.w, color: const Color(0xff666666)),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 12.w,
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 12.w,
              ),
              Container(
                alignment: Alignment.center,
                child: Text(
                  "${_contentController.text.length}/200",
                  style: TextStyle(
                      fontSize: 10.w,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xff666666)),
                ),
              ),
              SizedBox(
                height: 4.w,
              ),
              GestureDetector(
                onTap: () {
                  // controller.submitReplyEvaluate();
                  controller.submitReplyEvaluate(
                      _contentController.text, topId);
                },
                child: Text(
                  "发布",
                  style: TextStyle(
                      fontSize: 16.w,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xffcf5140)),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
