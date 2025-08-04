import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinchage_app/utils/color.dart';

class NoUnderlineText extends StatelessWidget {
  const NoUnderlineText({
    super.key,
    required this.textContent,
  });

  final String textContent;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: _getSpans(textContent, context),
      ),
    );
  }

  List<TextSpan> _getSpans(String text, BuildContext context) {
    final RegExp urlPattern = RegExp(
      r'((https?:\/\/)?([\w-]+\.)+[a-z]{2,}(:\d+)?(\/\S*)?)',
      caseSensitive: false,
    );

    final List<TextSpan> spans = [];
    int start = 0;

    // 找到所有超链接
    final matches = urlPattern.allMatches(text);
    for (final match in matches) {
      if (match.start > start) {
        // 添加普通文本部分
        spans.add(TextSpan(
          text: text.substring(start, match.start),
          style: TextStyle(
            color: COLOR.color_666666,
            fontSize: 14.w,
            fontWeight: FontWeight.w500,
            height: 1.3,
          ), // 普通文本样式
        ));
      }

      // 添加超链接部分
      final url = text.substring(match.start, match.end);
      spans.add(TextSpan(
        text: url,
        style: const TextStyle(
          color: Color(0xFF7774FD), // 超链接颜色
          decoration: TextDecoration.none, // 去掉下划线
        ),
        recognizer: TapGestureRecognizer()
          ..onTap = () {
            // 点击超链接的逻辑，例如打开浏览器
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Clicked: $url')),
            );
          },
      ));

      // 更新下一个起始位置
      start = match.end;
    }

    // 添加剩余的文本
    if (start < text.length) {
      spans.add(TextSpan(
        text: text.substring(start),
        style: TextStyle(
          color: COLOR.color_666666,
          fontSize: 14.w,
          fontWeight: FontWeight.w500,
          height: 1.3,
        ),
      ));
    }
    return spans;
  }
}
