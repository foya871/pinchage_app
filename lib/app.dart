import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:toastification/toastification.dart';

import 'assets/styles.dart';
import 'routes/pages.dart';
import 'routes/routes.dart';
import 'services/user_service.dart';
import 'utils/color.dart';
import 'utils/logger.dart';
import 'views/main/controllers/main_controller.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    ///入口路由
    const entranceRoute = Routes.launch;
    const defaultTextStyle = TextStyle(color: COLOR.primaryText);
    return ScreenUtilInit(
      designSize: const Size(400, 848),
      child: ToastificationWrapper(
        child: GetMaterialApp(
          theme: ThemeData(
            primaryColor: COLOR.themColor,
            scaffoldBackgroundColor: COLOR.scaffoldBg,
            textTheme: const TextTheme(
              displayLarge: defaultTextStyle,
              displayMedium: defaultTextStyle,
              displaySmall: defaultTextStyle,
              headlineLarge: defaultTextStyle,
              headlineMedium: defaultTextStyle,
              headlineSmall: defaultTextStyle,
              titleLarge: defaultTextStyle,
              titleMedium: defaultTextStyle,
              titleSmall: defaultTextStyle,
              bodyLarge: defaultTextStyle,
              bodyMedium: defaultTextStyle,
              bodySmall: defaultTextStyle,
              labelLarge: defaultTextStyle,
              labelMedium: defaultTextStyle,
              labelSmall: defaultTextStyle,
            ),
            textSelectionTheme: const TextSelectionThemeData(
              cursorColor: COLOR.themeSelectedColor, // 光标颜色
            ),
            tabBarTheme: const TabBarTheme(
              labelStyle: TextStyle(
                color: COLOR.color_333333,
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
              unselectedLabelStyle: TextStyle(
                color: COLOR.color_666666,
                fontSize: 16,
              ),
              dividerColor: COLOR.transparent,
            ),
            appBarTheme: AppBarTheme(
              centerTitle: true,
              scrolledUnderElevation: 0.0,
              backgroundColor: COLOR.transparent,
              titleTextStyle: const TextStyle(
                fontSize: 18,
                color: COLOR.color_333333,
                fontWeight: FontWeight.w500,
              ),
              elevation: 0,
              iconTheme: const IconThemeData(color: COLOR.black),
              surfaceTintColor: COLOR.hexColor('#ffffff'),
              actionsIconTheme:
                  IconThemeData(color: Styles.color.appBarIconColor),
              toolbarTextStyle: TextStyle(color: Styles.color.primaryText),
              systemOverlayStyle: const SystemUiOverlayStyle(
                  statusBarColor: Colors.transparent,
                  statusBarIconBrightness: Brightness.dark,
                  statusBarBrightness: Brightness.light,
                  systemNavigationBarColor: Colors.transparent,
                  systemNavigationBarIconBrightness: Brightness.dark),
            ),
            sliderTheme: const SliderThemeData(
              trackHeight: 6,
              disabledActiveTrackColor: COLOR.color_393939,
              disabledInactiveTrackColor: COLOR.color_393939,
              disabledThumbColor: COLOR.white,
              thumbColor: COLOR.white,
              disabledSecondaryActiveTrackColor: COLOR.color_393939,
              inactiveTrackColor: COLOR.color_393939,
              activeTickMarkColor: COLOR.color_B93FFF,
              activeTrackColor: COLOR.color_B93FFF,
            ),
            // tabBarTheme: TabBarTheme(
            //     indicator: UnderlineTabIndicator(
            //       borderRadius: BorderRadius.circular(1.5),
            //       borderSide: const BorderSide(
            //         color: Color(0xffff6699),
            //         width: 3,
            //       ),
            //     ),
            //     labelStyle: const TextStyle(
            //       color: Color(0xffff6699),
            //       fontSize: 17,
            //       fontWeight: FontWeight.w600,
            //     ),
            //     unselectedLabelStyle: const TextStyle(
            //       color: Color(0xff676c73),
            //       fontSize: 17,
            //       fontWeight: FontWeight.w500,
            //     )),
          ),
          initialRoute: entranceRoute,
          getPages: Pages.pages,
          navigatorObservers: [CustomNavigatorObserver()],
          builder: (context, child) {
            return FlutterSmartDialog(child: child);
          },
        ),
      ),
    );
  }
}

class CustomNavigatorObserver extends NavigatorObserver {
  @override
  void didPop(Route route, Route? previousRoute) {
    MainController? mainvc;
    try {
      // web页面刷新会丢失MainController
      mainvc = Get.find<MainController>();
    } catch (e) {
      logger.i(
          'didPop route:${route.settings.name},prev:${previousRoute?.settings.name}, $e');
    }

    final index = mainvc?.currentIndex.value;
    if (index == MainController.mine &&
        previousRoute != null &&
        (previousRoute.settings.name ?? '').startsWith("/home/")) {
      Get.find<UserService>().updateAll();
    }
    super.didPop(route, previousRoute);
  }
}
