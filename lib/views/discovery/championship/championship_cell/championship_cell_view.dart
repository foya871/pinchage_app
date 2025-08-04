import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/enum.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../../components/image_view.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../model/discovery/winner_bet_model.dart';
import 'cell_betlist.dart';
import 'championship_cell_controller.dart';

/// 单元格页面
class ChampionshipCellPage extends StatelessWidget {
  /// 会话类型
  final SessionType type;

  /// 获胜投注模型
  final WinnerBetModel model;

  /// 常量定义
  static const double _cellWidth = 306;
  static const double _cellHeight = 472;
  static const double _contentWidth = 258;
  static const double _contentHeight = 177;
  static const double _goldInputWidth = 285;
  static const double _goldInputHeight = 43;
  static const double _avatarSize = 25;
  static const double _avatarInnerSize = 23;
  static const double _borderRadius = 16;

  const ChampionshipCellPage(
      {super.key, required this.model, required this.type});

  @override
  Widget build(BuildContext context) {
    final ChampionshipCellController controller = Get.put(
        ChampionshipCellController(type: type, model: model),
        tag: type.name);

    return SizedBox(
      width: _cellWidth.w,
      height: _cellHeight.w,
      child: Stack(
        alignment: Alignment.center,
        children: [
          _buildBackground(),
          Positioned(
            top: 0,
            child: _buildSessionHeader(),
          ),
          Positioned(
            top: 60.w,
            child: Column(
              children: [
                _buildCurrentBetSection(controller),
                SizedBox(height: 15.w),
                _buildBetInfoSection(),
                SizedBox(height: 13.w),
                _buildGoldInputSection(controller),
                SizedBox(height: 11.w),
                _buildParticipantInfoSection(),
                SizedBox(height: 11.w),
                _buildParticipantList(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 构建背景
  Widget _buildBackground() {
    return ImageView(
        src: AppImagePath.discovery_championship_cell_bg,
        width: _cellWidth.w,
        height: _cellHeight.w,
        fit: BoxFit.fill);
  }

  /// 构建会话头部
  Widget _buildSessionHeader() {
    final String headerImage = type == SessionType.small
        ? AppImagePath.discovery_championship_session_small
        : type == SessionType.middle
            ? AppImagePath.discovery_championship_session_mid
            : AppImagePath.discovery_championship_session_big;

    return ImageView(
        src: headerImage, width: 154.w, height: 52.4.w, fit: BoxFit.fill);
  }

  /// 构建当前投注部分
  Widget _buildCurrentBetSection(ChampionshipCellController controller) {
    return SizedBox(
        width: _contentWidth.w,
        height: _contentHeight.w,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildTitle('当前投注'),
            SizedBox(height: 6.w),
            _buildProgressInfo(),
            SizedBox(height: 6.w),
            _buildProgressBar(),
            SizedBox(height: 6.w),
            _buildDescription(),
            SizedBox(height: 9.w),
            _buildHistoryButton(controller),
          ],
        ));
  }

  /// 构建标题
  Widget _buildTitle(String text) {
    return TextView(
        text: text,
        color: COLOR.color_C95500,
        fontSize: 17.w,
        fontWeight: FontWeight.w500);
  }

  /// 构建进度信息
  Widget _buildProgressInfo() {
    return SizedBox(
      height: 37.w,
      child: TextView(
          text: '${model.nowOpenPeriods}/${model.openPeriods}',
          fontSize: 26.w,
          fontWeight: FontWeight.bold),
    );
  }

  /// 构建进度条
  Widget _buildProgressBar() {
    return LinearProgressIndicator(
      value: model.nowOpenPeriods! / model.openPeriods!,
      color: COLOR.color_C95500,
      backgroundColor: COLOR.color_FFE1C2,
      minHeight: 8.w,
      borderRadius: BorderRadius.circular(4.w),
    );
  }

  /// 构建描述文本
  Widget _buildDescription() {
    return TextView(
        text: '达到目标后随机抽取一位参与用户获得约炮机会',
        color: COLOR.color_C95500,
        fontSize: 11.w,
        fontWeight: FontWeight.normal);
  }

  /// 构建历史记录按钮
  Widget _buildHistoryButton(ChampionshipCellController controller) {
    return TextView(
            text: '查看往期记录>',
            color: COLOR.color_C95500,
            fontSize: 15.w,
            fontWeight: FontWeight.w500)
        .onOpaqueTap(() => controller.queryHistoryRecord());
  }

  /// 构建投注信息部分
  Widget _buildBetInfoSection() {
    return SizedBox(
      width: _goldInputWidth.w,
      height: 25.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildMyBetInfo(),
          _buildWinnerInfo(),
        ],
      ),
    );
  }

  /// 构建我的投注信息
  Widget _buildMyBetInfo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        TextView(
                text: '我已投入:',
                color: COLOR.white,
                fontSize: 12.w,
                fontWeight: FontWeight.w500)
            .marginRight(2.w),
        TextView(
            text: '${model.totalInBet ?? 0}金币',
            color: COLOR.color_F6B569,
            fontSize: 12.w,
            fontWeight: FontWeight.w500),
      ],
    );
  }

  /// 构建获胜者信息
  Widget _buildWinnerInfo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextView(
                text: '上期中奖用户:',
                color: COLOR.white,
                fontSize: 12.w,
                fontWeight: FontWeight.w500)
            .marginRight(2.w),
        _buildWinnerAvatar(),
        TextView(
            text: model.winnerName ?? '',
            color: COLOR.color_F6B569,
            fontSize: 12.w,
            fontWeight: FontWeight.w500),
      ],
    );
  }

  /// 构建获胜者头像
  Widget _buildWinnerAvatar() {
    return Container(
      width: _avatarSize.w,
      height: _avatarSize.w,
      decoration: BoxDecoration(
        color: COLOR.color_F6B569,
        borderRadius: BorderRadius.circular(_avatarSize.w / 2),
      ),
      child: ImageView(
          src: model.winnerLogo ?? '',
          width: _avatarInnerSize.w,
          height: _avatarInnerSize.w,
          borderRadius: BorderRadius.circular(_avatarInnerSize.w / 2),
          defaultPlace: AppImagePath.app_default_avatar),
    ).marginRight(2.w);
  }

  /// 构建金币输入部分
  Widget _buildGoldInputSection(ChampionshipCellController controller) {
    return SizedBox(
      width: _goldInputWidth.w,
      height: _goldInputHeight.w,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
              child: ImageView(
                  src: AppImagePath.discovery_championship_gold_bg,
                  width: _goldInputWidth.w,
                  height: _goldInputHeight.w)),
          _buildGoldInputContent(controller),
        ],
      ),
    );
  }

  /// 构建金币输入内容
  Widget _buildGoldInputContent(ChampionshipCellController controller) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(width: 8.w),
        _buildGoldCutButton(controller),
        _buildGoldInputField(controller),
        _buildGoldAddButton(controller),
        const Spacer(),
        _buildGoldBuyButton(controller),
        SizedBox(width: 20.w),
      ],
    );
  }

  /// 构建金币减少按钮
  Widget _buildGoldCutButton(ChampionshipCellController controller) {
    return ImageView(
            src: AppImagePath.discovery_championship_gold_cut,
            width: 25.w,
            height: 25.w)
        .onOpaqueTap(() => controller.goldCut());
  }

  /// 构建金币输入框
  Widget _buildGoldInputField(ChampionshipCellController controller) {
    return Container(
      height: 28.w,
      width: 100.w,
      padding: EdgeInsets.only(bottom: 6.w),
      child: TextField(
        controller: controller.betAmountController,
        focusNode: controller.betAmountFocusNode,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onTapOutside: (value) => controller.betAmountFocusNode.unfocus(),
        decoration: InputDecoration(
          isDense: true,
          contentPadding: EdgeInsets.symmetric(vertical: 0.w),
          border: InputBorder.none,
        ),
        style: TextStyle(
          color: COLOR.color_C95500,
          fontSize: 20.w,
          fontWeight: FontWeight.bold,
        ),
      ),
    ).marginHorizontal(10.w);
  }

  /// 构建金币增加按钮
  Widget _buildGoldAddButton(ChampionshipCellController controller) {
    return ImageView(
            src: AppImagePath.discovery_championship_gold_add,
            width: 25.w,
            height: 25.w)
        .onOpaqueTap(() => controller.goldAdd());
  }

  /// 构建金币购买按钮
  Widget _buildGoldBuyButton(ChampionshipCellController controller) {
    return TextView(
            text: '投入金币',
            color: COLOR.color_C95500,
            fontSize: 15.w,
            fontWeight: FontWeight.w500)
        .onOpaqueTap(() => controller.goldBuy());
  }

  /// 构建参与者信息部分
  Widget _buildParticipantInfoSection() {
    return SizedBox(
      width: _goldInputWidth.w,
      height: 20.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextView(
              text: '本期已有${model.nowJoin ?? 0}人参与',
              fontSize: 14.w,
              color: Colors.white),
          TextView(text: '投注记录>', fontSize: 14.w, color: Colors.white)
              .onOpaqueTap(() => _bettingRecord()),
        ],
      ),
    );
  }

  /// 构建参与者列表
  Widget _buildParticipantList() {
    return SizedBox(
        height: 52.w,
        width: 292.w,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: model.nowJoinList!.length,
          itemBuilder: (context, index) =>
              _buildParticipantItem(model.nowJoinList![index]),
        ));
  }

  /// 构建参与者项目
  Widget _buildParticipantItem(NowJoinList item) {
    return SizedBox(
      height: 52.w,
      width: 52.w,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
              width: 32.w,
              height: 32.w,
              decoration: BoxDecoration(
                color: COLOR.color_F6B569,
                borderRadius: BorderRadius.circular(16.w),
              ),
              child: ImageView(
                src: item.logo ?? '',
                width: 30.w,
                height: 30.w,
                borderRadius: BorderRadius.circular(15.w),
                defaultPlace: AppImagePath.app_default_avatar,
              )),
          TextView(
              text: item.nickName ?? '',
              fontSize: 12.w,
              color: COLOR.color_F6B569,
              fontWeight: FontWeight.w500,
              overflow: TextOverflow.ellipsis)
        ],
      ),
    ).marginRight(5.w);
  }

       /**
       * 构建底部弹窗内容
       * @returns Widget
       */
  /// 显示投注记录
  void _bettingRecord() {
    Get.bottomSheet(
      Container(
        width: double.infinity,
        height: 500.w,
        padding: EdgeInsets.only(
          left: 18.w,
          right: 16.w,
          top: 27.w,
          bottom: 30.w,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16.w),
            topRight: Radius.circular(16.w),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _buildBetRecordHeader(),
            _buildBetRecordTitle(),
            Expanded(
              child: CellBetList(numberId: model.numberId!),
            ),
          ],
        ),
      ),
    );
  }

  /// 构建投注记录头部
  Widget _buildBetRecordHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(width: 30.w, height: 30.w),
        TextView(
          text: '投注记录',
          color: COLOR.color_333333,
          fontSize: 18.w,
          fontWeight: FontWeight.w500,
        ),
        GestureDetector(
          onTap: () => Get.back(),
          child: ImageView(
            src: AppImagePath.discovery_signin_close,
            width: 30.w,
            height: 30.w,
          ),
        ),
      ],
    ).marginOnly(bottom: 15.w);
  }

  /// 构建投注记录标题
  Widget _buildBetRecordTitle() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: 140.w,
          height: 20.w,
          child: TextView(
            text: '投注用户',
            color: COLOR.color_666666,
            fontSize: 14.w,
          ),
        ),
        SizedBox(
          width: 72.w,
          height: 20.w,
          child: TextView(
            text: '时间',
            color: COLOR.color_666666,
            fontSize: 15.w,
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(
          width: 140.w,
          height: 20.w,
          child: TextView(
            text: '金额',
            color: COLOR.color_666666,
            fontSize: 15.w,
            textAlign: TextAlign.end,
          ),
        ),
      ],
    ).marginOnly(bottom: 14.w);
  }
}
