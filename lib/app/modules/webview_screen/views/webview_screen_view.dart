import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/shared/widgets/text/x_text_widget.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../controllers/webview_screen_controller.dart';

class WebviewScreenView extends GetView<WebviewScreenController> {
  const WebviewScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        //extendBodyBehindAppBar: true,
        appBar: AppBar(
            backgroundColor: ThemeConfig.primaryColor,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
              onPressed: () {
                Get.back();
              },
            ),
            centerTitle: true,
            title: Obx(
              () => XTextWidget(
                text: controller.title.value,
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            )),
        body: buildBody(context));
  }

  Widget buildBody(BuildContext context) {
    return Center(
      child: WebViewWidget(
        controller: controller.webViewController,
      ),
    );
  }
}
