import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/main/controllers/main_controller.dart';
import 'package:rankdmeesuk/app/modules/webview_screen/bindings/webview_screen_binding.dart';
import 'package:rankdmeesuk/app/modules/webview_screen/views/webview_screen_view.dart';
import 'package:rankdmeesuk/app/shared/widgets/text/x_text_widget.dart';

class SidebarMenuView extends GetView<MainController> {
  const SidebarMenuView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConfig.primaryColor,
      body: Obx(
        () => buildBody(context),
      ),
    );
  }

  Widget buildBody(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildDrawerHeader(),
          buildDrawerList(),
        ],
      ),
    );
  }

  Widget buildDrawerHeader() {
    return Container(
      padding: EdgeInsets.only(top: 60.h, left: 20, bottom: 20),
      decoration: BoxDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 12),
          XTextWidget(
            text: '${controller.member.value?.memberFirstname ?? ''} ${controller.member.value?.memberLastname ?? ''}',
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
          SizedBox(height: 4),
          XTextWidget(
            text: controller.member.value?.memberIdcard ?? '',
            color: Colors.white,
            fontSize: 14,
          )
        ],
      ),
    );
  }

  Widget buildDrawerList() {
    return Expanded(
      child: ListView.builder(
        padding: const EdgeInsets.only(top: 0),
        itemCount: controller.sideBarMenus.length,
        itemBuilder: (context, index) {
          final item = controller.sideBarMenus[index];
          final isSelected = index == 1;
          return Container(
            color: isSelected ? Colors.white.withOpacity(0.15) : Colors.transparent,
            child: ListTile(
              leading: CachedNetworkImage(
                imageUrl: item.icon ?? '',
                height: 35,
                width: 35,
                color: isSelected ? Color(0xFF016667) : Color(0xFFC6D05C),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
              title: XTextWidget(
                text: item.name ?? '',
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              onTap: () {
                if (item.linkUrl != null && item.linkUrl!.isNotEmpty) {
                  Get.to(
                    () => WebviewScreenView(),
                    binding: WebviewScreenBinding(),
                    transition: Transition.rightToLeft,
                    arguments: {
                      "title": item.name,
                      "webview_url": item.linkUrl,
                    },
                  );
                }
              },
            ),
          );
        },
      ),
    );
  }
}
