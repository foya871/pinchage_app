import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinchage_app/components/text_view.dart';

import '../utils/color.dart';

class CustomSwitchButton extends StatefulWidget {
  final bool value;
  final bool enable;
  final ValueChanged<bool>? onChanged;
  final Color activeColor = COLOR.color_C74E42;
  final Color inactiveColor = COLOR.color_a0a0a0;
  final double width;
  final double height;

  const CustomSwitchButton({
    super.key,
    required this.value,
    required this.enable,
    this.onChanged,
    this.width = 50.0,
    this.height = 24.0,
  });

  @override
  State<CustomSwitchButton> createState() => _CustomSwitchState();
}

class _CustomSwitchState extends State<CustomSwitchButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    // 計算滑動距離
    final slideDistance = (widget.width - 24.w) / 24.w;
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 0.0),
      end: Offset(slideDistance, 0.0),
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _colorAnimation = ColorTween(
      begin: widget.inactiveColor,
      end: widget.activeColor,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    // 設置初始狀態
    if (widget.value) {
      _controller.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(CustomSwitchButton oldWidget) {
    super.didUpdateWidget(oldWidget);

    // 當值改變時更新動畫
    if (widget.value != oldWidget.value) {
      if (widget.value) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }

    // 更新顏色動畫
    _colorAnimation = ColorTween(
      begin: widget.inactiveColor.withOpacity(0.6),
      end: widget.activeColor,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (widget.enable == false) {
      return;
    }
    if (widget.onChanged != null) {
      widget.onChanged!(!widget.value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: const Offset(0, 2),
      child: GestureDetector(
        onTap: _handleTap,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Opacity(
              opacity: widget.enable ? 1 : 0.5,
              child: Container(
                clipBehavior: Clip.none,
                width: widget.width + 2.w,
                height: widget.height + 2.w,
                decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.circular((widget.height + 2.w) / 2),
                  color:
                      widget.value ? widget.activeColor : widget.inactiveColor,
                ),
                padding: EdgeInsets.all(1.w),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    widget.value
                        ? Positioned(
                            top: 4.w,
                            bottom: 0,
                            left: 7.w,
                            child: Text('否',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12.w,
                                  fontFamily: 'PingFang SC',
                                  fontWeight: FontWeight.w400,
                                )),
                          )
                        : Positioned(
                            top: 4.w,
                            bottom: 0,
                            right: 7.w,
                            child: Text('是',
                                style: TextStyle(
                                  color: COLOR.color_666666,
                                  fontSize: 12.w,
                                  fontFamily: 'PingFang SC',
                                  fontWeight: FontWeight.w400,
                                )),
                          ),
                    SlideTransition(
                      position: _slideAnimation,
                      child: SizedBox(
                        width: 24.w,
                        height: widget.height,
                        child: Stack(
                          children: [
                            // 關閉狀態的圖片
                            Transform.scale(
                              scale: 1.0,
                              child: Opacity(
                                opacity: 1 - _controller.value,
                                child: Container(
                                  width: 24.w,
                                  height: 24.w,
                                  decoration: BoxDecoration(
                                      color: widget.enable
                                          ? Colors.white
                                          : Colors.white60,
                                      borderRadius:
                                          BorderRadius.circular(24.w)),
                                  alignment: Alignment.center,
                                  child: TextView(
                                    text: "否",
                                    fontSize: 12.w,
                                    color: widget.value
                                        ? COLOR.white
                                        : COLOR.color_333333,
                                  ),
                                ),
                              ),
                            ),
                            // 開啟狀態的圖片
                            Transform.scale(
                              scale: 1.0,
                              child: Opacity(
                                opacity: _controller.value,
                                child: Container(
                                  width: 24.w,
                                  height: 24.w,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadius.circular(24.w)),
                                  alignment: Alignment.center,
                                  child: TextView(
                                    text: "是",
                                    fontSize: 12.w,
                                    color: widget.value
                                        ? COLOR.color_C74E42
                                        : COLOR.color_666666,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
