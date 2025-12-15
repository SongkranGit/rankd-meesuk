import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/main/controllers/main_controller.dart';
import 'package:rankdmeesuk/app/modules/main/views/main_tabbar_view.dart';
import 'package:rankdmeesuk/app/modules/main/views/sidebar_menu_view.dart';

class MainView extends GetView<MainController> {
  @override
  Widget build(BuildContext context) {
    Get.put(MainController());
    return ZoomDrawer(
      controller: controller.zoomDrawerController,
      menuScreen: SidebarMenuView(),
      mainScreen: MainTabBarView(),
      borderRadius: 24.0,
      showShadow: true,
      angle: 0.0,
      drawerShadowsBackgroundColor: Colors.grey,
      slideWidth: MediaQuery.of(context).size.width * 0.8,
      menuBackgroundColor: ThemeConfig.primaryColor,
      isRtl: true,
    );
  }
}
