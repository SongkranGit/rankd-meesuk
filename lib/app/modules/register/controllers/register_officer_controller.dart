import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class RegisterOfficerController extends GetxController {
  late WebViewController webViewController;
  final String url = "https://rankdmeesuk.ddc.moph.go.th/staff_mobile";

  @override
  void onInit() async {
    super.onInit();
    webViewController = WebViewController();
    webViewController.setJavaScriptMode(JavaScriptMode.unrestricted);
    await webViewController.loadRequest(Uri.parse(url));
    webViewController.addJavaScriptChannel(
      'Toaster',
      onMessageReceived: (JavaScriptMessage message) {},
    );
    webViewController.setOnConsoleMessage((JavaScriptConsoleMessage consoleMessage) {
      debugPrint('== JS == ${consoleMessage.level.name}: ${consoleMessage.message}');
    });
    webViewController.addJavaScriptChannel(
      'FlutterCallback',
      onMessageReceived: (JavaScriptMessage message) {
        Get.back();
        Get.back();
      },
    );
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
