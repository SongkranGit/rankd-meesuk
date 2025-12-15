import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/home/controllers/home_webview_controller.dart';
import 'package:rankdmeesuk/app/shared/widgets/text/x_text_widget.dart';
import 'package:webview_flutter/webview_flutter.dart';

class HomeWebviewView extends GetView<HomeWebviewController> {
  const HomeWebviewView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back_ios, size: 25.w, color: Colors.white),
        ),
        title: Obx(
          () => XTextWidget(
            text: controller.webViewTitle.value,
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
      body: Center(
          child: WebViewWidget(
        controller: controller.webViewController,
      )),
    );
  }
}
