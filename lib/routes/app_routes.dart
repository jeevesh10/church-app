import 'package:flutter/material.dart';
import '../presentation/activity_overview_screen/activity_overview_screen.dart';

import '../presentation/app_navigation_screen/app_navigation_screen.dart';

class AppRoutes {
  static const String activityOverviewScreen = '/activity_overview_screen';
  static const String activityOverviewScreenInitialPage =
      '/activity_overview_screen_initial_page';

  static const String appNavigationScreen = '/app_navigation_screen';
  static const String initialRoute = '/';

  static Map<String, WidgetBuilder> get routes => {
    activityOverviewScreen: ActivityOverviewScreen.builder,
    appNavigationScreen: AppNavigationScreen.builder,
    initialRoute: AppNavigationScreen.builder,
  };
}
