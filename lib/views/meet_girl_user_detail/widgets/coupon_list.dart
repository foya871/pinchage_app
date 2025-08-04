import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/model/coupon_cell_model/coupon_cell_model.dart';
import 'package:pinchage_app/utils/utils.dart';

class ChooseCoupon extends StatelessWidget {
  const ChooseCoupon({
    super.key,
    required this.couponList,
    required this.onChooseCoupon,
    required this.onClose,
  });

  final List<CouponCellModel> couponList;
  final Function(CouponCellModel? coupon) onChooseCoupon;
  final Function() onClose;

  Widget _buildTitle() => Text(
        '选择抵扣券',
        style: TextStyle(
          fontSize: 18.w,
          fontWeight: FontWeight.w800,
          color: const Color(0xff333333),
        ),
      );

  Widget _buildCloseButton() => GestureDetector(
        onTap: () {
          onClose();
        },
        child: Image.asset(
          AppImagePath.icons_ic_close,
          width: 30.w,
        ),
      );

  Widget _buildCouponItem(CouponCellModel coupon) => Container(
        width: 368.w,
        height: 55.w,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImagePath.discovery_bg_coupon),
          ),
        ),
        child: Row(
          children: [
            Expanded(
                child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 8.0.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        AppImagePath.icons_ic_rmb,
                        width: 19.w,
                      ),
                      Text.rich(
                          style: TextStyle(
                            fontSize: 15.w,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xffffdab0),
                          ),
                          TextSpan(children: [
                            TextSpan(
                              text: "${coupon.amount}",
                            ),
                            const TextSpan(text: "元金币抵扣券*1")
                          ]))
                    ],
                  ),
                  Container(
                      width: 160.w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xffFFDAB0).withValues(alpha: .5),
                        borderRadius: BorderRadius.circular(10.w),
                      ),
                      child: Text.rich(
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 9.w,
                          color: Colors.white,
                        ),
                        TextSpan(
                          children: [
                            const TextSpan(
                              text: '有效期至',
                            ),
                            TextSpan(
                              text: Utils.dateFmt(
                                coupon.expireTime ?? '',
                                [
                                  'yyyy',
                                  '.',
                                  'mm',
                                  '.',
                                  'dd',
                                  ':',
                                  'HH',
                                  ':',
                                  'mm'
                                ],
                                // false,
                              ),
                            ),
                          ],
                        ),
                      )),
                ],
              ),
            )),
            Container(
              width: 103.5.w,
              alignment: Alignment.center,
              child: GestureDetector(
                onTap: () {
                  onChooseCoupon(coupon);
                },
                child: Container(
                  width: 60.w,
                  height: 28.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xffffdab0),
                    borderRadius: BorderRadius.all(
                      Radius.circular(14.w),
                    ),
                  ),
                  child: Text(
                    "去使用",
                    style: TextStyle(
                      fontSize: 13.w,
                      color: const Color(0xffd85f44),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      );

  Widget _buildNotUseCouponButton() => GestureDetector(
        onTap: () {
          onChooseCoupon(null);
        },
        child: Container(
          height: 44.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: const Color(0xffc74e42),
            borderRadius: BorderRadius.circular(22.w),
          ),
          child: Text("不使用抵扣券",
              style: TextStyle(
                fontSize: 15.w,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              )),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.w),
      color: Colors.white,
      height: Get.height * 0.5,
      child: Stack(children: [
        Column(
          children: [
            _buildTitle(),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.only(top: 16.w, bottom: 16.w),
                itemCount: couponList.length,
                separatorBuilder: (context, index) => SizedBox(
                  height: 10.w,
                ),
                itemBuilder: (context, index) =>
                    _buildCouponItem(couponList[index]),
              ),
            ),
            SizedBox(height: 16.w),
            _buildNotUseCouponButton(),
            SizedBox(
              height: 16.w,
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
