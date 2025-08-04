import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/short_widget/video_base_cell.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/model/play/video_detail_model.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/ad_jump.dart';
import 'package:pinchage_app/utils/enum.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/utils/initAdvertisementInfo.dart';
import 'package:pinchage_app/utils/utils.dart';
import 'package:pinchage_app/views/player/controllers/video_play_controller.dart';

import '../../../components/ad_cells/ad_list_cell.dart';
import '../../../components/ad_cells/style.dart';
import '../../../components/grid_view/heighted_grid_view.dart';

class PlayIntroView extends StatelessWidget {
  final VideoPlayController vc;

  const PlayIntroView({super.key, required this.vc});

  Widget _buildItem({
    required String icon,
    required String title,
    VoidCallback? onTap,
  }) {
    return Container(
      height: 36.w,
      width: 144.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18.w),
        color: Colors.white,
        border: Border.all(
          color: const Color(0xfff3eeea),
          width: 1.w,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            icon,
            width: 22.w,
            height: 22.w,
          ),
          2.horizontalSpace,
          TextView(
            text: title,
            color: const Color(0xff888888),
            fontSize: 12.w,
          )
        ],
      ),
    ).onTap(() => onTap?.call());
  }

  Widget _buildCenterBtns() {
    return Center(
      child: SizedBox(
        width: 318.w,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildItem(icon: AppImagePath.player_playnum, title: _playnum),
            _buildItem(
                icon: _favImg, title: _favNum, onTap: () => vc.toggleFav()),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return TextView(
      text: _title,
      fontSize: 16.w,
      color: Colors.black,
      fontWeight: FontWeight.bold,
    );
  }

  VideoDetail get _video => vc.video.value;
  bool get _vip => _video.videoType == VideoTypeValueEnum.VIP;

  bool get _guessLike => vc.guessLikeItems.value.isNotEmpty;

  String get _title => _video.title ?? '';
  String get _playnum => '${Utils.numFmt(_video.fakeWatchNum ?? 0)}次播放';
  String get _favImg => _video.favorite == true
      ? AppImagePath.player_fav_y
      : AppImagePath.player_fav;

  String get _favNum => Utils.numFmt(_video.fakeFavorites ?? 0);

  Widget _buildGuessLikeList() {
    return HeightedGridView.sliver(
      scrollDirection: Axis.vertical,
      crossAxisCount: 2,
      rowMainAxisAlignment: MainAxisAlignment.start,
      itemCount: vc.guessLikeItems.length,
      columnSpacing: 8.w,
      itemBuilder: (ctx, i) => VideoBaseCell.small(
        video: vc.guessLikeItems[i],
        onTap: () =>
            vc.fetchVideoDetailByVideoId(vc.guessLikeItems[i].videoId ?? 0),
      ),
      rowSepratorBuilder: (ctx, i) => 15.w.verticalSpace,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: CustomScrollView(
            slivers: [
              10.verticalSpace.sliverBox,
              _buildTitle().sliverBox,
              12.verticalSpace.sliverBox,
              _buildCenterBtns().sliverBox,
              12.verticalSpace.sliverBox,
              const AdListCell(
                      adPlaceEnum: AdPlaceNameEnum.BT_BANNER,
                      style: AdListCellStyle.square)
                  .marginHorizontal(16.w)
                  .sliver,
              if (_guessLike) 12.verticalSpace.sliverBox,
              if (_guessLike)
                TextView(
                  text: '视频推荐',
                  fontSize: 15.w,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ).sliverBox,
              if (_guessLike) 12.verticalSpace.sliverBox,
              if (_guessLike) _buildGuessLikeList(),
            ],
          ),
        ),
      ],
    ).baseMarginHorizontal;
  }
}
