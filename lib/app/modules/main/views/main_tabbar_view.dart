import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart' show CachedNetworkImage;
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/home/views/home_view.dart';
import 'package:rankdmeesuk/app/modules/main/models/menu.dart';
import 'package:rankdmeesuk/app/shared/widgets/sidebar/sidebar_drawer.dart';

import '../../../shared/widgets/text/x_text_widget.dart' show XTextWidget;
import '../../assessment/views/assessment_view.dart' show AssessmentView;
import '../../knowledge/views/knowledge_view.dart' show KnowledgeView;
import '../../news/views/news_view.dart' show NewsView;
import '../controllers/main_controller.dart';

class MainTabBarView extends GetView<MainController> {
  const MainTabBarView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() => SafeArea(
          top: false,
          bottom: !Platform.isIOS,
          child: Scaffold(
            body: TabBarView(
              physics: NeverScrollableScrollPhysics(),
              controller: controller.tabController,
              children: [
                NewsView(),
                KnowledgeView(),
                HomeView(),
                AssessmentView(),
                SizedBox(),
              ],
            ),
            drawer: SidebarDrawer(
              onPressLogout: () {
                controller.logout(context);
              },
              sidbarMenuIcon: {},
              memberFullname: '',
              sideBarMenus: [],
            ),
            bottomNavigationBar: buildCurvedNavigationBar(context),
          ),
        ));
  }

  Widget buildCurvedNavigationBar(BuildContext context) {
    if (controller.bottomTabMenus.isEmpty) {
      return SizedBox();
    }
    return CurvedNavigationBar(
      key: controller.bottomNavigationKey,
      index: controller.currentTabIndex.value,
      items: buildBottomMenuList(),
      color: Colors.white,
      buttonBackgroundColor: Colors.white,
      backgroundColor: Color(0xFF5AB2A6),
      animationCurve: Curves.easeInOut,
      animationDuration: Duration(milliseconds: 600),
      onTap: (index) {
        if (index == 4) {
          ZoomDrawer.of(context)!.toggle();
        } else {
          controller.currentTabIndex.value = index;
          controller.tabController.index = index;
        }

        Menu selectedMenu = controller.bottomTabMenus[index];
        controller.selectedBottomMenu.value = selectedMenu.type ?? '';
        print('Selected menu: ${selectedMenu.name}');
      },
      letIndexChange: (index) => true,
    );
  }

  List<Widget> buildBottomMenuList() {
    List<Widget> menuList = [];
    for (var menu in controller.bottomTabMenus) {
      menuList.add(buildTab(
        tabIndex: menu.id!,
        menu: menu,
        isSelected: controller.selectedBottomMenu.value == menu.type,
      ));
    }
    return menuList;
  }

  Widget buildTab({
    required tabIndex,
    required Menu menu,
    required bool isSelected,
  }) {
    var imageUrl = isSelected ? menu.subicon ?? '' : menu.icon ?? '';
    return Container(
      padding: EdgeInsets.all(5),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 5),
          CachedNetworkImage(
            imageUrl: imageUrl,
            height: 35,
            width: 35,
            color: isSelected ? ThemeConfig.primaryColor : Color(0xFFC6D05C),
            errorWidget: (context, url, error) => Icon(Icons.error),
          ),
          XTextWidget(
            text: menu.name ?? '',
            fontSize: 10,
            fontWeight: FontWeight.w500,
            maxLines: 2,
            textAlign: TextAlign.center,
          )
        ],
      ),
    );
  }
}
