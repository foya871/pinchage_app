/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-28 10:02:57
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-12 19:39:18
 * @FilePath: /pinchage_app/lib/components/announcement/announcement.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'dart:ui';

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/assets/styles.dart';
import 'package:pinchage_app/components/announcement/notice_view.dart';
import 'package:pinchage_app/components/announcement/version_update_view.dart';
import 'package:pinchage_app/components/easy_button.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/http/service/api_service.dart';
import 'package:pinchage_app/model/activity/activity_model.dart';
import 'package:pinchage_app/model/advertisements/ad_resp_model.dart';
import 'package:pinchage_app/model/advertisements/app_update.dart';
import 'package:pinchage_app/model/announcement/announcement.dart';
import 'package:pinchage_app/model/announcement/home_activity.dart';
import 'package:pinchage_app/utils/ad_jump.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/context_link.dart';
import 'package:pinchage_app/utils/enum.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/utils/initAdvertisementInfo.dart';

import '../../http/api/api.dart';
import '../../model/advertisements/home_list_ad.dart';
import '../../utils/logger.dart';
import '../text_view.dart';

///作为安卓更新用的
Future<String?> fetchLandMarkURL() async {
  try {
    final result = await Api.getShareLink();
    final url = result?.url ?? '';
    return url;
  } catch (e) {
    logger.d('$e');
    return null;
  }
}

void showAllEntranceAds(
    {bool? justBullet = false, VoidCallback? dismissAction}) async {
  ValueNotifier<int> acitveIdx = ValueNotifier(0);
  List<Widget> _toastList = [];

  ///下一个或者直接消失
  // ignore: no_leading_underscores_for_local_identifiers
  void _dismissOrNextAction() {
    if (acitveIdx.value == _toastList.length - 1) {
      SmartDialog.dismiss();
      if (justBullet == true) {
        dismissAction?.call();
      }
    } else {
      acitveIdx.value += 1;
    }
  }

  // ignore: no_leading_underscores_for_local_identifiers
  Widget _buildActivityAd(ActivityModel activity) {
    return Container(
      width: 300.w,
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ValueListenableBuilder(
              valueListenable: acitveIdx,
              builder: (context, value, index) {
                return ImageView(
                  src: activity.coverPicture ?? '',
                  width: 300.w,
                  fit: BoxFit.fitWidth,
                  defaultPlace: AppImagePath.app_default_placeholder_v,
                ).onTap(() => kAdjump(activity.actUrl, activity.actId));
              }),
          10.verticalSpaceFromWidth,
          Icon(size: 40.w, Icons.cancel, color: Colors.white)
              .onTap(_dismissOrNextAction),
        ],
      ),
    );
  }

  // ignore: no_leading_underscores_for_local_identifiers
  Widget _buildActivityUI(AdvertisementInfos model) {
    return Container(
      width: 300.w,
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ValueListenableBuilder(
              valueListenable: acitveIdx,
              builder: (context, value, index) {
                return ImageView(
                  src: model.adImage ?? '',
                  defaultPlace: AppImagePath.app_default_placeholder_v,
                  width: 300.w,
                  fit: BoxFit.fitWidth,
                ).onTap(() => kAdjump(model.adJump, model.adId ?? 0));
              }),
          10.verticalSpaceFromWidth,
          Icon(
            size: 40.w,
            Icons.cancel,
            color: Colors.white,
          ).onTap(_dismissOrNextAction)
        ],
      ),
    );
  }

  bool _isAd(dynamic v) => v is AdvertisementInfos;
  bool _isAct(dynamic v) => v is ActivityModel;

  Widget _buildVerticalAds(List<dynamic> models) {
    return Container(
      width: 330.w,
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            constraints: BoxConstraints(
                maxHeight: 460.w, minWidth: 330.w, maxWidth: 330.w),
            child: SingleChildScrollView(
              child: Wrap(
                runSpacing: 5.w,
                children: models.map(
                  (e) {
                    final img = _isAd(e)
                        ? e.adImage ?? ''
                        : _isAct(e)
                            ? e.coverPicture ?? ''
                            : "";
                    final url = _isAd(e)
                        ? e.adJump ?? ''
                        : _isAct(e)
                            ? e.actUrl ?? ''
                            : "";
                    final adId = _isAd(e)
                        ? e.adId
                        : _isAct(e)
                            ? e.actId
                            : 0;
                    final type = _isAd(e) ? 1 : 2;
                    return ImageView(
                      src: img,
                      width: 330.w,
                      height: 150.w,
                      borderRadius: BorderRadius.circular(5.w),
                    ).onTap(() => kAdjump(url, adId ?? 0, type));
                  },
                ).toList(),
              ),
            ),
          ),
          10.verticalSpaceFromWidth,
          Icon(size: 40.w, Icons.cancel, color: Colors.white)
              .onTap(_dismissOrNextAction)
        ],
      ),
    );
  }

  // ignore: no_leading_underscores_for_local_identifiers
  Widget _buildOpenScreenAds(List<AdvertisementInfos> ads) {
    final itemGap = 15.w;
    final containerW = 336.w;
    final itemW = (containerW - itemGap * 3) / 4.0;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          constraints: BoxConstraints(maxHeight: 510.w),
          width: containerW,
          child: SingleChildScrollView(
            child: Wrap(
              spacing: itemGap,
              runSpacing: 5.w,
              children: ads
                  .map((v) => SizedBox(
                        width: itemW,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ImageView(
                              src: v.adImage ?? '',
                              width: itemW,
                              height: itemW,
                              borderRadius: BorderRadius.circular(5.w),
                            ),
                            5.w.verticalSpaceFromWidth,
                            EasyButton.child(
                              Text('立即下载',
                                  style:
                                      kTextStyle(Colors.white, fontsize: 12.w)),
                              width: 60.w,
                              height: 20.w,
                              borderRadius: BorderRadius.circular(6.w),
                              backgroundColor: COLOR.themeSelectedColor,
                            )
                          ],
                        ).onOpaqueTap(() {
                          kAdjump(v.adJump ?? '', v.adId);
                        }),
                      ))
                  .toList(),
            ),
          ),
        ),
        10.w.verticalSpaceFromWidth,
        Icon(
          Icons.cancel,
          color: Colors.white,
          size: 40.w,
        ).onTap(_dismissOrNextAction),
      ],
    );
  }

  AppUpdateModel? versionModel;

  String? androidApkURL;
  if (!kIsWeb && justBullet == false) {
    androidApkURL = await fetchLandMarkURL();
  }

  ///系统更新
  if (!kIsWeb && justBullet == false) {
    versionModel = await Api.checkVersion();
    // versionModel = AppUpdateModel.test();
    logger.d('update:${versionModel != null}');
    if (versionModel != null && versionModel.hasNewVersion == true) {
      _toastList.add(VersionUpdateView(
        model: versionModel,
        androidApk: androidApkURL,
        dismiss: _dismissOrNextAction,
      ));
    }
  }

  ///公告
  if (justBullet == false) {
    final model = await httpInstance.get<AnnouncementModel>(
        url: 'sys/ann', complete: AnnouncementModel.fromJson);
    if (model != null) {
      _toastList.add(NoticeView(
        model: model,
        dismiss: _dismissOrNextAction,
      ));
    }
  }

  ///开屏广告
  if (justBullet == false) {
    final models =
        initSequenceAdvertisementInfo(AdPlaceNameEnum.INDEX_POP_ICON);
    if (models.isNotEmpty == true) {
      _toastList.add(_buildOpenScreenAds(models));
    }
  }

  ///弹窗广告
  final models = initSequenceAdvertisementInfo(AdPlaceNameEnum.BULLET_WIDGET);
  if (models.isNotEmpty) {
    final items = models.slices(3);
    if (items.isNotEmpty) {
      for (List<AdvertisementInfos> arr in items) {
        _toastList.add(_buildVerticalAds(arr));
      }
    }
  }

  /// 弹窗广告
  //活动 +弹窗广告
  final activityRspModel = await httpInstance.get<HomeActivityModel>(
      url: 'activity/indexActs', complete: HomeActivityModel.fromJson);
  if (activityRspModel != null && activityRspModel is HomeActivityModel) {
    final List<ActivityModel> actList = activityRspModel.actList ?? [];
    if (actList.isNotEmpty) {
      final items = actList.slices(3);
      if (items.isNotEmpty) {
        for (List<ActivityModel> arr in items) {
          _toastList.add(_buildVerticalAds(arr));
        }
      }
    }
  }

  showAllAds({
    bool clickMaskDismiss = false,
    double width = double.infinity,
    double height = double.infinity,
  }) async {
    final filter = ImageFilter.blur(sigmaX: 10, sigmaY: 10.0);
    SmartDialog.show(
        maskColor: const Color.fromRGBO(0, 0, 0, 0.5),
        builder: (_) {
          return BackdropFilter(
            filter: filter,
            child: ValueListenableBuilder(
              valueListenable: acitveIdx,
              builder: (context, value, child) {
                return _toastList[value];
              },
            ),
          );
        },
        clickMaskDismiss: clickMaskDismiss,
        onMask: () {
          if ((GetPlatform.isAndroid &&
              versionModel != null &&
              versionModel.hasNewVersion == true &&
              versionModel.isForceUpdate == true)) {
            return;
          }
          _dismissOrNextAction();
        });
  }

  if (_toastList.isEmpty) {
    if (justBullet == true) {
      dismissAction?.call();
    }
  } else {
    await showAllAds();
  }
}
