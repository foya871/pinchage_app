import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/color.dart';

class TasteTeaTabBar extends StatefulWidget {
  const TasteTeaTabBar({
    super.key,
    required this.tabStrings,
    required this.imagePath,
    required this.controller,
    this.isScrollable,
    this.labelColor,
    this.labelStyle,
    this.unselectedLabelColor,
    this.unselectedLabelStyle,
    this.tabAlignment,
    this.labelPadding,
    this.padding,
    this.imageWidth,
    this.imageHeight,
    this.tabBarHeight,
  });

  final List<String> tabStrings;
  final TabController controller;
  final String imagePath;
  final bool? isScrollable;
  final Color? labelColor;
  final TextStyle? labelStyle;
  final Color? unselectedLabelColor;
  final TextStyle? unselectedLabelStyle;
  final TabAlignment? tabAlignment;
  final EdgeInsets? labelPadding;
  final EdgeInsetsGeometry? padding;
  final double? imageWidth; // tab选中样式的字体不一样，这个图片的宽高也需要调整
  final double? imageHeight;
  final double? tabBarHeight;

  @override
  State<StatefulWidget> createState() {
    return _CustomImageTabBarState();
  }
}

class _CustomImageTabBarState extends State<TasteTeaTabBar> {
  ui.Image? _image;

  Future<ui.Image> loadImage(String path) async {
    ByteData data = await rootBundle.load(path);
    ui.Codec codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
    ui.FrameInfo fi = await codec.getNextFrame();
    return fi.image;
  }

  @override
  void initState() {
    loadImage(widget.imagePath).then(
      (value) {
        if (mounted) {
          setState(
            () {
              _image = value;
            },
          );
        }
      },
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.tabBarHeight ?? 36.w,
      child: TabBar(
        controller: widget.controller,
        tabs: widget.tabStrings
            .map((e) => Text(e))
            .toList(),
        isScrollable: widget.isScrollable ?? true,
        indicatorSize: TabBarIndicatorSize.label,
        tabAlignment: widget.tabAlignment ?? TabAlignment.start,
        dividerColor: COLOR.transparent,
        overlayColor: WidgetStateProperty.all(COLOR.transparent),
        labelStyle: widget.labelStyle ??
            TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: COLOR.color_333333),
        unselectedLabelStyle: widget.unselectedLabelStyle ??
            TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.normal,
              color: COLOR.color_666666,
            ),
        labelColor: widget.labelColor ?? COLOR.color_333333,
        indicatorAnimation: TabIndicatorAnimation.elastic,
        unselectedLabelColor: widget.unselectedLabelColor ?? COLOR.color_666666,
        labelPadding: widget.labelPadding ??
            EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.w),
        indicatorPadding: EdgeInsets.zero,
        indicator: ImageTabIndicator(
            image: _image,
            imageHeight: widget.imageHeight ?? 28.w,
            imageWidth: widget.imageWidth ?? 28.w),
        padding: widget.padding,
      ),
    );
  }
}

class ImageTabIndicator extends Decoration {
  // final BoxPainter _painter;
  ui.Image? image;
  final double imageWidth;
  final double imageHeight;

  ImageTabIndicator(
      {double radius = 0,
      this.image,
      required this.imageWidth,
      required this.imageHeight});

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _ImagePainter(this, image);
  }

  Rect _indicatorRectFor(Rect indicator, TextDirection textDirection) {
    return Rect.fromLTWH(
        //距离左边距
        indicator.right - imageWidth + 5.w,
        // 距离上边距
        0.w,
        imageWidth,
        imageHeight);
  }

  @override
  Path getClipPath(Rect rect, TextDirection textDirection) {
    rect = _indicatorRectFor(rect, textDirection);
    return Path()..addRect(rect);
  }
}

class _ImagePainter extends BoxPainter {
  ui.Image? image;
  late Rect rect;
  final ImageTabIndicator decoration;

  _ImagePainter(this.decoration, this.image);

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    assert(configuration.size != null);
    // 以offset坐标为左上角 size为宽高的矩形
    final Rect rect = offset & configuration.size!;
    final TextDirection textDirection = configuration.textDirection!;
    // 返回tab矩形
    final Rect indicator = decoration._indicatorRectFor(rect, textDirection);
    if (image != null) {
      paintImage(
          canvas: canvas,
          rect: indicator,
          image: image!,
          fit: BoxFit.fitHeight);
    }
  }
}
