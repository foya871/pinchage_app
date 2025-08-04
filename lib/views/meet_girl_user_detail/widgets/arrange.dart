import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/generate/app_image_path.dart';

class ArrangeWidget extends StatefulWidget {
  const ArrangeWidget({
    super.key,
    required this.onClose,
    required this.timePrice,
    required this.extraItemPrice,
    required this.onArrange,
  });

  final Function() onClose;

  final Function(Map<String, dynamic>) onArrange;

  final Map<String, int> timePrice;

  final Map<String, int> extraItemPrice;

  @override
  State<ArrangeWidget> createState() => _ArrangeWidgetState();
}

class _ArrangeWidgetState extends State<ArrangeWidget> {
  static const Color selectedTextColor = Color(0xffffffff);
  static const Color unSelectedTextColor = Color(0xff333333);
  static const Color selectedBgColor = Color(0xffc74e42);
  static Color unSelectedBgColor =
      const Color(0xff999999).withValues(alpha: .1);
  static const Color commentTextColor = Color(0xff666666);
  List<(String, int)> get _timePriceList =>
      widget.timePrice.entries.map((e) => (e.key, e.value)).toList();

  List<(String, int)> get _extraItemPriceList =>
      widget.extraItemPrice.entries.map((e) => (e.key, e.value)).toList();

  static BorderRadius commentBorderRadius = BorderRadius.circular(8.w);

  final TextEditingController _imController = TextEditingController();

  final List<(String, String)> _imList = [
    ("手机号", "mobile"),
    ("微信", "wx"),
    ("QQ", "qq"),
  ];

  String _imKey = '';

  String? _selectedTime;

  int get _totalPrice {
    int total = 0;
    if (_selectedTime != null) {
      total += _timePriceList
          .firstWhere((element) => element.$1 == _selectedTime)
          .$2;
    }
    if (_selectedExtraItemList.isNotEmpty) {
      total += _extraItemPriceList
          .where((element) => _selectedExtraItemList.contains(element.$1))
          .fold(0, (previousValue, element) => previousValue + element.$2);
    }
    return total;
  }

  final List<String> _selectedExtraItemList = [];

  void _onArrange() {
    debugPrint('imKey: ${_imController.text}');
    if (_imController.text.isEmpty || _imKey.isEmpty) {
      SmartDialog.showNotify(msg: "请输入联系方式", notifyType: NotifyType.warning);
      return;
    }

    if (_selectedTime == null) {
      SmartDialog.showNotify(msg: "请选择时长", notifyType: NotifyType.warning);
      return;
    }

    // if (_selectedExtraItemList.isEmpty) {
    //   SmartDialog.showNotify(msg: "请选择服务", notifyType: NotifyType.warning);
    //   return;
    // }

    Map<String, dynamic> params = {};

    if (_imKey == "mobile") {
      params.addAll({"mobile": _imController.text});
    } else if (_imKey == "wx") {
      params.addAll({"wx": _imController.text});
    } else if (_imKey == "qq") {
      params.addAll({"qq": _imController.text});
    }

    if (_selectedTime != null) {
      params.addAll({"serviceTime": _selectedTime});
    }

    if (_selectedExtraItemList.isNotEmpty) {
      params.addAll({"extraItems": _selectedExtraItemList});
    }

    widget.onArrange(params);
  }

  Widget _buildTitle() => Text(
        '预约',
        style: TextStyle(
          fontSize: 18.w,
          fontWeight: FontWeight.w800,
          color: unSelectedTextColor,
        ),
      );

  Widget _buildCloseButton() => GestureDetector(
        onTap: () {
          widget.onClose();
        },
        child: Image.asset(
          AppImagePath.icons_ic_close,
          width: 30.w,
        ),
      );

  Widget _buildItemTitle(String title, {String? subTitle}) => Container(
        alignment: Alignment.centerLeft,
        padding: EdgeInsets.only(bottom: 10.w),
        child: Text.rich(TextSpan(
          children: [
            TextSpan(
                text: title,
                style: TextStyle(
                    fontSize: 16.w,
                    fontWeight: FontWeight.w800,
                    color: unSelectedTextColor)),
            if (subTitle != null)
              TextSpan(
                text: subTitle,
                style: TextStyle(
                  fontSize: 12.w,
                  color: const Color(0xff666666),
                ),
              ),
          ],
        )),
      );

  Widget _buildTimeAbout() => Column(
        children: [
          _buildItemTitle("选择时长"),
          GridView.count(
            crossAxisCount: 3,
            childAspectRatio: 115.8 / 34,
            mainAxisSpacing: 10.w,
            crossAxisSpacing: 10.w,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            children: [
              for (var item in _timePriceList)
                GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedTime = item.$1;
                      });
                    },
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: _selectedTime == item.$1
                            ? selectedBgColor
                            : unSelectedBgColor,
                        borderRadius: commentBorderRadius,
                      ),
                      child: Text(
                        "${item.$1}分钟",
                        style: TextStyle(
                          fontSize: 13.w,
                          color: _selectedTime == item.$1
                              ? selectedTextColor
                              : unSelectedTextColor,
                        ),
                      ),
                    ))
            ],
          )
        ],
      );

  Widget _buildExtraItemAbout() => Column(
        // mainAxisSize: MainAxisSize.min,
        children: [
          _buildItemTitle("选择服务"),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: _extraItemPriceList.length,
              separatorBuilder: (context, index) => SizedBox(height: 10.w),
              itemBuilder: (context, index) {
                final item = _extraItemPriceList[index];

                bool isSelected = _selectedExtraItemList.contains(item.$1);

                return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedExtraItemList.add(item.$1);
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          vertical: 16.w, horizontal: 15.w),
                      decoration: BoxDecoration(
                        borderRadius: commentBorderRadius,
                        color: isSelected ? selectedBgColor : unSelectedBgColor,
                      ),
                      child: Row(
                        children: [
                          Text(
                            item.$1,
                            style: TextStyle(
                                fontSize: 13.w,
                                fontWeight: FontWeight.w800,
                                color: isSelected
                                    ? selectedTextColor
                                    : unSelectedTextColor),
                          ),
                          Expanded(child: Container()),
                          Text(
                            "${item.$2}金币",
                            style: TextStyle(
                              fontSize: 13.w,
                              fontWeight: FontWeight.w800,
                              color: isSelected
                                  ? selectedTextColor
                                  : unSelectedTextColor,
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Image.asset(
                            isSelected
                                ? AppImagePath.icons_ic_item_select_1
                                : AppImagePath.icons_ic_item_select_0,
                            width: 16.w,
                          )
                        ],
                      ),
                    ));
              },
            ),
          ),
          SizedBox(height: 16.w),
        ],
      );

  Widget _buildImAbout() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          _buildItemTitle("联系方式", subTitle: "(支付完成后,请保持联系方式畅通)"),
          Wrap(
            spacing: 10.w,
            runSpacing: 10.w,
            alignment: WrapAlignment.start,
            runAlignment: WrapAlignment.start,
            children: [
              for (var item in _imList)
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _imKey = item.$2;
                    });
                  },
                  child: Container(
                    width: 90.w,
                    height: 34.w,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: _imKey == item.$2
                          ? selectedBgColor
                          : unSelectedBgColor,
                      borderRadius: commentBorderRadius,
                    ),
                    child: Text(
                      item.$1,
                      style: TextStyle(
                        fontSize: 13.w,
                        fontWeight: FontWeight.w700,
                        color: _imKey == item.$2
                            ? selectedTextColor
                            : unSelectedTextColor,
                      ),
                    ),
                  ),
                )
            ],
          ),
          SizedBox(
            height: 12.w,
          ),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
            ),
            decoration: BoxDecoration(
              color: unSelectedBgColor,
              borderRadius: commentBorderRadius,
            ),
            child: TextField(
              controller: _imController,
              decoration: InputDecoration(
                hintText: "请输入联系方式",
                hintStyle: TextStyle(fontSize: 13.w, color: commentTextColor),
                border: InputBorder.none,
              ),
            ),
          )
        ],
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.w),
      color: Colors.white,
      height: Get.height * 0.68,
      child: Stack(children: [
        Column(
          children: [
            _buildTitle(),
            SizedBox(height: 16.w),
            _buildImAbout(),
            SizedBox(height: 16.w),
            _buildTimeAbout(),
            SizedBox(height: 16.w),
            Expanded(child: _buildExtraItemAbout()),
            SizedBox(
              height: 16.w,
            ),
            Row(
              children: [
                Text.rich(TextSpan(
                  style: TextStyle(
                    fontSize: 15.w,
                    color: commentTextColor,
                    fontWeight: FontWeight.w800,
                  ),
                  children: [
                    const TextSpan(text: "合计："),
                    TextSpan(
                        text: "$_totalPrice金币",
                        style: const TextStyle(
                          color: selectedBgColor,
                        )),
                  ],
                )),
                Expanded(child: Container()),
                GestureDetector(
                  onTap: _onArrange,
                  child: Container(
                    width: 108.w,
                    height: 40.w,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: selectedBgColor,
                      borderRadius: BorderRadius.circular(20.w),
                    ),
                    child: Text(
                      "立即预约",
                      style: TextStyle(fontSize: 15.w, color: Colors.white),
                    ),
                  ),
                )
              ],
            ),
            SizedBox(
              height: 26.w,
            )
          ],
        ),
        Positioned(
          top: 0,
          right: 0,
          child: _buildCloseButton(),
        )
      ]),
    );
  }
}
