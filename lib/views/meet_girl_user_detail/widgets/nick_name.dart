import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NickNameWidget extends StatelessWidget {
  const NickNameWidget({
    super.key,
    required this.nickName,
  });

  final String nickName;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      child: Text(
        nickName,
        style: TextStyle(
          fontSize: 18.w,
          color: const Color(0xff000000),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
