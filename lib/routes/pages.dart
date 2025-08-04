/*
 * @Author: wangdazhuang
 * @Date: 2024-08-16 16:31:12
 * @LastEditTime: 2025-05-11 11:35:14
 * @LastEditors: david wumingshi555888@gmail.com
 * @Description: 
 * @FilePath: /pinchage_app/lib/routes/pages.dart
 */
import 'package:get/get.dart';
import 'package:pinchage_app/components/image_viewer/image_viewer_bindings.dart';
import 'package:pinchage_app/components/image_viewer/image_viewer_page.dart';
import 'package:pinchage_app/launch_page.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/views/ai/bindings/ai_home_page_bindinds.dart';
import 'package:pinchage_app/views/ai/bindings/ai_record_page_bindings.dart';
import 'package:pinchage_app/views/ai/views/ai_home_page.dart';
import 'package:pinchage_app/views/ai/views/ai_record_page.dart';
import 'package:pinchage_app/views/community/release/release_community_page.dart';
import 'package:pinchage_app/views/community/release/release_community_page_controller.dart';
import 'package:pinchage_app/views/discovery/championship/history_record/history_record_view.dart';
import 'package:pinchage_app/views/discovery/pin_cha/tea_naked_chat/join_chat_page.dart';
import 'package:pinchage_app/views/discovery/flowers_record/record_of_flowers_page.dart';
import 'package:pinchage_app/views/discovery/select_city/select_city_page.dart';
import 'package:pinchage_app/views/discovery/you_xuan/merchant_controller.dart';
import 'package:pinchage_app/views/discovery/you_xuan/private_custom/private_release/private_release_view.dart';

import 'package:pinchage_app/views/guide_to_preventing_fraud/page.dart';
import 'package:pinchage_app/views/home/records/records_controller.dart';
import 'package:pinchage_app/views/home/records/records_page.dart';

import 'package:pinchage_app/views/main/bindings/main_bindings.dart';
import 'package:pinchage_app/views/main/views/main_page.dart';
import 'package:pinchage_app/views/mine/broker_certification/broker_certification_page.dart';
import 'package:pinchage_app/views/mine/broker_certification/broker_certification_page_controller.dart';
import 'package:pinchage_app/views/mine/earn_by_sharing/earn_by_sharing_page.dart';
import 'package:pinchage_app/views/mine/earn_by_sharing/earn_by_sharing_page_controller.dart';
import 'package:pinchage_app/views/mine/edit_userinfo/edituserinfo_page.dart';
import 'package:pinchage_app/views/mine/edit_userinfo/edituserinfo_page_bindings.dart';
import 'package:pinchage_app/views/mine/fans_followers/controllers/fans_followers_page_controller.dart';
import 'package:pinchage_app/views/mine/fans_followers/views/fans_followers_page.dart';
import 'package:pinchage_app/views/mine/favorite/controllers/mine_favorite_brushvideo_controller.dart';
import 'package:pinchage_app/views/mine/favorite/controllers/mine_favorite_collection_controller.dart';
import 'package:pinchage_app/views/mine/favorite/controllers/mine_favorite_community_controller.dart';
import 'package:pinchage_app/views/mine/favorite/controllers/mine_favorite_video_controller.dart';
import 'package:pinchage_app/views/mine/favorite/views/favorite_page_tab.dart';
import 'package:pinchage_app/views/mine/login/login_page.dart';
import 'package:pinchage_app/views/mine/login/login_register_page_bindings.dart';
import 'package:pinchage_app/views/mine/mine_collect/message_collect_controller.dart';
import 'package:pinchage_app/views/mine/mine_collect/message_collect_page.dart';
import 'package:pinchage_app/views/mine/mine_retrieve/mine_retrieve_account.dart';
import 'package:pinchage_app/views/mine/my_appointment/complaint/complaint_controller.dart';
import 'package:pinchage_app/views/mine/my_appointment/complaint/complaint_page.dart';
import 'package:pinchage_app/views/mine/my_appointment/evaluate/evaluate_controller.dart';
import 'package:pinchage_app/views/mine/my_appointment/evaluate/evaluate_page.dart';
import 'package:pinchage_app/views/mine/my_income/income_item_detail_page.dart';
import 'package:pinchage_app/views/mine/my_income/my_income_page.dart';
import 'package:pinchage_app/views/mine/my_income/my_income_page_controller.dart';
import 'package:pinchage_app/views/mine/my_appointment/my_appointment_controller.dart';
import 'package:pinchage_app/views/mine/my_appointment/my_appointment_page.dart';
import 'package:pinchage_app/views/mine/new_follower/controllers/new_followers_page_controller.dart';
import 'package:pinchage_app/views/mine/new_follower/views/new_followers_page.dart';
import 'package:pinchage_app/views/mine/points_detail/points_detail_controller.dart';
import 'package:pinchage_app/views/mine/points_detail/points_detail_view.dart';
import 'package:pinchage_app/views/mine/publish/mine_publish_page.dart';
import 'package:pinchage_app/views/mine/publish/mine_publish_page_controller.dart';
import 'package:pinchage_app/views/mine/qr_code_scanner/qr_code_scanner.dart';
import 'package:pinchage_app/views/mine/regist/register_page.dart';
import 'package:pinchage_app/views/mine/setting/mine_setting_page.dart';
import 'package:pinchage_app/views/mine/setting/mineset_page_bindings.dart';
import 'package:pinchage_app/views/mine/vip_wallet/recharge_record/recharge_record_page.dart';
import 'package:pinchage_app/views/mine/vip_wallet/recharge_record/recharge_record_page_controller.dart';
import 'package:pinchage_app/views/mine/vip_wallet/vip_wallet_page.dart';
import 'package:pinchage_app/views/mine/vip_wallet/vip_wallet_page_controller.dart';

import 'package:pinchage_app/views/no_signal/no_net_work_page.dart';
import 'package:pinchage_app/views/no_signal/no_signal.dart';
import 'package:pinchage_app/views/player/common_player_page.dart';
import 'package:pinchage_app/views/player/video_play_page.dart';
import 'package:pinchage_app/views/portray/portray_controller.dart';
import 'package:pinchage_app/views/portray/portray_page.dart';
import 'package:pinchage_app/views/portray_play/binding.dart';
import 'package:pinchage_app/views/portray_play/view.dart';
import 'package:pinchage_app/views/promotion/certification/certification_controller.dart';
import 'package:pinchage_app/views/promotion/certification/certification_page.dart';
import 'package:pinchage_app/views/promotion/gold_records/gold_records_controller.dart';
import 'package:pinchage_app/views/promotion/gold_records/gold_records_page.dart';
import 'package:pinchage_app/views/promotion/invited_records/invited_records_controller.dart';
import 'package:pinchage_app/views/promotion/invited_records/invited_records_page.dart';
import 'package:pinchage_app/views/promotion/publish/publish_controller.dart';
import 'package:pinchage_app/views/promotion/publish/publish_page.dart';
import 'package:pinchage_app/views/promotion/publish/publish_rule_page.dart';
import 'package:pinchage_app/views/promotion/rules/rules_page.dart';
import 'package:pinchage_app/views/promotion/share/share_page.dart';
import 'package:pinchage_app/views/promotion/withdrawal/withdrawal_controller.dart';
import 'package:pinchage_app/views/promotion/withdrawal/withdrawal_page.dart';
import 'package:pinchage_app/views/search/search_page.dart';
import 'package:pinchage_app/views/search/search_page_controller.dart';
import 'package:pinchage_app/views/search/search_result/search_result_page.dart';
import 'package:pinchage_app/views/share/share_page_controller.dart';
import 'package:pinchage_app/views/shi_pin/bindings/content/content_wh_bindings.dart';
import 'package:pinchage_app/views/shi_pin/bindings/rank/shi_pin_rank_page_bindings.dart';
import 'package:pinchage_app/views/shi_pin/bindings/station/station_detail_with_ranking_page_bindings.dart';
import 'package:pinchage_app/views/shi_pin/bindings/station/station_detail_with_sorting_page_bindings.dart';
import 'package:pinchage_app/views/shi_pin/views/content/content_wh_page.dart';
import 'package:pinchage_app/views/shi_pin/views/rank/shi_pin_rank_page.dart';
import 'package:pinchage_app/views/shi_pin/views/station/station_detail_with_ranking_page.dart';
import 'package:pinchage_app/views/shi_pin/views/station/station_detail_with_sorting_page.dart';
import 'package:pinchage_app/views/meet_girl_user_detail/bindings.dart';
import 'package:pinchage_app/views/meet_girl_user_detail/view.dart';
import 'package:pinchage_app/views/videotag/bindings/tag_videos_page_bindings.dart';
import 'package:pinchage_app/views/videotag/views/tag_videos_page.dart';
import '../views/community/detail/community_detail_page.dart';
import '../views/community/detail/community_detail_page_controller.dart';
import '../views/community/release/select_tags.dart';
import '../views/discovery/championship/championship_view.dart';
import '../views/discovery/pin_cha/tea_naked_chat/join_chat_page_controllder.dart';
import '../views/discovery/pin_cha/tea_naked_chat/tea_naked_chat_page.dart';
import '../views/discovery/pin_cha/tea_naked_chat/tea_naked_chat_page_controller.dart';
import '../views/discovery/role_center/role_center_view.dart';
import '../views/discovery/select_city/select_city_controller.dart';
import '../views/discovery/signin/exchange_record_page.dart';
import '../views/discovery/signin/exchange_record_page_controller.dart';
import '../views/discovery/signin/signin_page.dart';
import '../views/discovery/you_xuan/private_custom/my_demand/my_demand_view.dart';
import '../views/discovery/you_xuan/private_custom/my_orders/my_orders_view.dart';
import '../views/discovery/you_xuan/private_custom/private_custom_detail/private_custom_detail_view.dart';
import '../views/discovery/you_xuan/private_custom/private_custom_view.dart';
import '../views/discovery/you_xuan/private_custom/private_play_rule/private_play_rule_view.dart';
import '../views/discovery/you_xuan/video_authentication_view.dart';
import '../views/discovery/you_xuan/merchant_view.dart';

// import '../views/discovery/signin/signin_view.dart';
import '../views/community/topic/topic_detail_page.dart';
import '../views/community/topic/topic_detail_page_controller.dart';
import '../views/mine/activity_list/activity_list_page.dart'
    show ActivityListPage;
import '../views/mine/activity_list/activity_list_page_controller.dart'
    show ActivityListPageController;
import '../views/mine/activity_list_detail/activity_list_detail_page.dart';
import '../views/mine/activity_list_detail/activity_list_detail_page_controller.dart'
    show ActivityListDetailPageController;
import '../views/mine/message/message_center/message_center_page.dart';
import '../views/mine/message/message_center/message_center_page_controller.dart';
import '../views/mine/message/message_detail/message_detail_controller.dart';
import '../views/mine/message/message_detail/message_detail_page.dart';
import '../views/mine/mine_group/mine_group_page.dart' show MineGroupPage;
import '../views/mine/mine_group/mine_group_page_controller.dart'
    show MineGroupPageController;
import '../views/mine/my_income/income_item_detail_page_controller.dart';
import '../views/mine/my_publish/my_publish_controller.dart';
import '../views/mine/my_publish/my_publish_page.dart' show MyPublishPage;
import '../views/mine/my_unlock/controllers/my_unlock_page_controller.dart'
    show MyUnlockPageController;
import '../views/mine/my_unlock/views/my_unlock_page.dart' show MyUnlockPage;
import '../views/player/controllers/common_video_play_controller.dart';
import '../views/player/controllers/video_play_controller.dart';
import '../views/search/search_result/search_result_page_controller.dart';
import '../views/share/share_page.dart';

class Pages {
  Pages._();

  static final pages = [
    GetPage(name: Routes.no_net_work, page: () => const NoNetWorkPage()),
    GetPage(name: Routes.noSignal, page: () => const NoSignalPage()),
    GetPage(
      name: Routes.main,
      page: () => const MainPage(),
      binding: MainBindings(),
    ),
    GetPage(
      name: Routes.login,
      page: () => const LoginPage(),
      binding: LoginRegisterPageBindings(),
    ),
    GetPage(
      name: Routes.register,
      page: () => const RegisterPage(),
      binding: LoginRegisterPageBindings(),
    ),
    GetPage(
      name: Routes.pointsDetailPage,
      page: () => PointsDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => PointsDetailController());
      }),
    ),
    GetPage(
      name: Routes.retrieveaccount,
      page: () => const MineRetrieveAccount(),
    ),
    // GetPage(
    //   name: Routes.minesmessageinformation,
    //   page: () => const MessageInformationPage(),
    //   binding: BindingsBuilder(() {
    //     Get.lazyPut<MessageInformationPageController>(
    //         () => MessageInformationPageController());
    //   }),
    // ),
    GetPage(
      name: Routes.favorite,
      page: () => FavoriteTabPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MineFavoriteVideoController>(
            () => MineFavoriteVideoController());
        Get.lazyPut<MineFavoriteBrushVideoController>(
            () => MineFavoriteBrushVideoController());
        Get.lazyPut<MineFavoriteCollectionController>(
            () => MineFavoriteCollectionController());
        Get.lazyPut<MineFavoriteCommunityController>(
            () => MineFavoriteCommunityController());
      }),
    ),
    GetPage(
      name: Routes.mine_fans_followers,
      page: () => const FansFollowersPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<FansFollowersPageController>(
            () => FansFollowersPageController());
      }),
    ),
    GetPage(
      name: Routes.minegroup,
      page: () => const MineGroupPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MineGroupPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_my_unlock_page,
      page: () => const MyUnlockPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MyUnlockPageController>(() => MyUnlockPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_my_activity_page,
      page: () => const ActivityListPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ActivityListPageController>(
            () => ActivityListPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_my_activity_detial_page,
      page: () => const ActivityListDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ActivityListDetailPageController>(
            () => ActivityListDetailPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_my_publish_page,
      page: () => const MyPublishPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MyPublishPageController>(() => MyPublishPageController());
      }),
    ),

    GetPage(
      name: Routes.mine_collect_page,
      page: () =>  MessageCollectPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MessageCollectController>(() => MessageCollectController());
      }),
    ),


    GetPage(
      name: Routes.minePublish,
      page: () => const MinePublishPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MinePublishPageController());
      }),
    ),
    GetPage(
      name: Routes.brokerCertification,
      page: () => BrokerCertificationPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<BrokerCertificationPageController>(
            () => BrokerCertificationPageController());
      }),
    ),
    GetPage(
      name: Routes.mineEarnBysharing,
      page: () => const EarnBySharingPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<EarnBySharingPageController>(
            () => EarnBySharingPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_new_followers,
      page: () => const NewFollowersPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<NewFollowersPageController>(
            () => NewFollowersPageController());
      }),
    ),
    GetPage(
      name: Routes.scannercode,
      page: () => ScanPage(),
    ),
    GetPage(
      name: Routes.settingpage,
      page: () => const MineSettingPage(),
      binding: MineSetPageBindings(),
    ),
    GetPage(
      name: Routes.launch,
      page: () => const LaunchPage(),
    ),
    GetPage(
      name: Routes.videoplay,
      page: () => const VideoPlayPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<VideoPlayController>(() => VideoPlayController());
      }),
    ),
    GetPage(
      name: Routes.search,
      page: () => SearchPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SearchPageController());
      }),
    ),
    GetPage(
      name: Routes.searchResult,
      page: () => const SearchResultPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SearchResultPageController());
      }),
    ),
    GetPage(
      name: Routes.tagVideos,
      page: () => const TagVideosPage(),
      binding: TagVideosPageBindings(),
    ),
    GetPage(
      name: Routes.commonplayer,
      page: () => const CommonPlayerPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<CommonVideoPlayerController>(
            () => CommonVideoPlayerController());
      }),
    ),
    GetPage(
      name: Routes.stationDetailSorting,
      page: () => const StationDetailWithSortingPage(),
      binding: StationDetailWithSortingPageBindings(),
    ),
    GetPage(
      name: Routes.stationDetailRanking,
      page: () => const StationDetailWithRankingPage(),
      binding: StationDetailWithRankingPageBindings(),
    ),
    GetPage(
      name: Routes.imageviewer,
      page: () => const ImageViewer(),
      binding: ImageViewerBindings(),
    ),
    GetPage(
      name: Routes.portrayPlay,
      page: () => const PortrayPlayPage(),
      binding: PicturePlayBindings(),
    ),
    GetPage(
      name: Routes.portray,
      page: () => const PortrayPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => PortrayController());
      }),
    ),
    GetPage(
      name: Routes.meetGirlUserDetail,
      page: () => MeetGirlUserDetailPage(
        meetUserId: Get.arguments['meetUserId'],
      ),
      binding: MeetGirlUserDetailBinding(),
    ),
    GetPage(
      name: Routes.records,
      page: () => const RecordsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => RecordsController());
      }),
    ),
    GetPage(
      name: Routes.guideToPreventingFraud,
      page: () => const GuideToPreventingFraudPage(),
    ),
    GetPage(
      name: Routes.share,
      page: () => const ShareMoneyPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SharePageController());
      }),
    ),
    ...promotion,
    ...ai,
    ...content,
    ...community,
    ...mine,
    ...discovery,
  ];

  static final promotion = <GetPage>[
    GetPage(
      name: Routes.promotionRules,
      page: () => const RulesPage(),
    ),
    GetPage(
      name: Routes.promotionShare,
      page: () => const SharePage(),
    ),
    GetPage(
      name: Routes.promotionCertification,
      page: () => const CertificationPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<CertificationController>(() => CertificationController());
      }),
    ),
    GetPage(
      name: Routes.promotionPublish,
      page: () => const PublishPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<PublishController>(() => PublishController());
      }),
    ),
    GetPage(
      name: Routes.promotionPublishRules,
      page: () => const PublishRulePage(),
    ),
    GetPage(
      name: Routes.promotionInvitedRecords,
      page: () => const InvitedRecordsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<InvitedRecordsController>(() => InvitedRecordsController());
      }),
    ),
    GetPage(
      name: Routes.promotionGoldRecordsPage,
      page: () => const GoldRecordsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<GoldRecordsController>(() => GoldRecordsController());
      }),
    ),
    GetPage(
      name: Routes.promotionWithdrawal,
      page: () => const WithdrawalPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<WithdrawalController>(() => WithdrawalController());
      }),
    ),
  ];

  static final discovery = <GetPage>[
    GetPage(
      name: Routes.selectCity,
      page: () => const SelectCityPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SelectCityController>(() => SelectCityController());
      }),
    ),
    GetPage(
      name: Routes.signin,
      page: () => const SigninPage(),
    ),
    GetPage(
      name: Routes.exchangeRecord,
      page: () => const ExchangeRecordPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ExchangeRecordPageController>(
            () => ExchangeRecordPageController());
      }),
    ),
    GetPage(
      name: Routes.teaNakedChat,
      page: () => const TeaNakedChatPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<TeaNakedChatPageController>(
            () => TeaNakedChatPageController());
      }),
    ),
    GetPage(
      name: Routes.joinChat,
      page: () => const JoinChatPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<JoinChatPageControllder>(() => JoinChatPageControllder());
      }),
    ),
    GetPage(
      name: Routes.championship,
      page: () => ChampionshipPage(),
    ),
    GetPage(
      name: Routes.historyrecord,
      page: () => HistoryRecordPage(),
    ),
    GetPage(
      name: Routes.merchant,
      page: () => const MerchantView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MerchantController>(() => MerchantController());
      }),
    ),
    GetPage(
      name: Routes.videoAuthentication,
      page: () => const VideoAuthenticationView(),
    ),
    GetPage(
      name: Routes.flowersRecord,
      page: () => const RecordOfFlowersPage(),
    ),
    GetPage(
      name: Routes.privateCustom,
      page: () => PrivateCustomPage(),
    ),
    GetPage(
      name: Routes.privateCustomDetail,
      page: () => PrivateCustomDetailPage(),
    ),
    GetPage(
      name: Routes.privateCustomRelease,
      page: () => PrivateReleasePage(),
    ),
    GetPage(
      name: Routes.privateCustomPlayRule,
      page: () => PrivatePlayRulePage(),
    ),
    GetPage(
      name: Routes.privateCustomMyDemand,
      page: () => MyDemandPage(),
    ),
    GetPage(
      name: Routes.privateCustomMyOrders,
      page: () => MyOrdersPage(),
    ),
    GetPage(
      name: Routes.roleCenter,
      page: () => RoleCenterPage(userId: Get.arguments['userId']),
    ),
  ];
  static final ai = <GetPage>[
    GetPage(
      name: Routes.aiHome,
      page: () => const AiPage(),
      binding: AiHomePageBindinds(),
    ),
    GetPage(
      name: Routes.aiRecord,
      page: () => const AiRecordPage(),
      binding: AiRecordPageBindings(),
    ),
    // GetPage(
    //   name: Routes.aiFaceImageUpload,
    //   page: () => const AiFaceImageUploadPage(),
    //   binding: AiFaceImageUploadPageBindings(),
    // ),
    // GetPage(
    //   name: Routes.aiFaceVideoUpload,
    //   page: () => const AiFaceVideoUploadPage(),
    //   binding: AiFaceVideoUploadPageBindings(),
    // ),
  ];

  static final content = <GetPage>[
    GetPage(
      name: Routes.contentWh,
      page: () => const ContentWhPage(),
      binding: ContentWhPageBindings(),
    ),
    GetPage(
      name: Routes.rank,
      page: () => const ShiPinRankPage(),
      binding: ShiPinRankPageBindings(),
    ),
  ];

  static final community = <GetPage>[
    GetPage(
      name: Routes.topicDetail,
      page: () => const TopicDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => TopicDetailPageController());
      }),
    ),
    GetPage(
      name: Routes.communityDetail,
      page: () => CommunityDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => CommunityDetailPageController());
      }),
    ),
    GetPage(
      name: Routes.communityRelease,
      page: () => ReleaseCommunityPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ReleaseCommunityPageController());
      }),
    ),
    GetPage(
      name: Routes.communityTopicList,
      page: () => SelectTags(),
    ),
  ];
  static final mine = [
    GetPage(
      name: Routes.commonplayer,
      page: () => const CommonPlayerPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<CommonVideoPlayerController>(
            () => CommonVideoPlayerController());
      }),
    ),
    GetPage(
      name: Routes.vip,
      page: () => const VipWalletPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => VipWalletPageController());
      }),
    ),
    GetPage(
      name: Routes.mineRechargeRecord,
      page: () => const RechargeRecordPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => RechargeRecordPageController());
      }),
    ),
    GetPage(
      name: Routes.mineIncomeList,
      page: () => MyIncomePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MyIncomePageController());
      }),
    ),
    GetPage(
      name: Routes.mineIncomeDetail,
      page: () => IncomeItemDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => IncomeItemDetailPageController());
      }),
    ),
    GetPage(
      name: Routes.myAppointment,
      page: () => const MyAppointmentPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MyAppointmentController>(() => MyAppointmentController());
      }),
    ),
    GetPage(
      name: Routes.edituserinfo,
      page: () => const EditUserInfoPage(),
      binding: EditUserInfoPageBindings(),
    ),

    GetPage(
      name: Routes.mineMessageCenter,
      page: () => const MessageCenterPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MessageCenterPageController());
      }),
    ),
    GetPage(
      name: Routes.mineMessageDetail,
      page: () => const MessageDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MessageDetailPageController());
      }),
    ),
    GetPage(
      name: Routes.meetComplaint,
      page: () => const ComplaintPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ComplaintController());
      }),
    ),
    GetPage(
      name: Routes.meetEvaluate,
      page: () => const EvaluatePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => EvaluateController());
      }),
    ),
  ];
}
