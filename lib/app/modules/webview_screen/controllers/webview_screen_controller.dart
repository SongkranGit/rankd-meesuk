import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebviewScreenController extends GetxController {
  final WebViewController webViewController = WebViewController();
  RxString title = "".obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments['title'] != null && Get.arguments['webview_url'] != null) {
      title(Get.arguments['title']);
      var url = Get.arguments['webview_url'];
      webViewController
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setNavigationDelegate(
          NavigationDelegate(
            onPageStarted: (String url) {
              debugPrint('✅ Page started loading: $url');
              // แสดง Loading indicator เมื่อเริ่มโหลดหน้าเว็บ
              Get.dialog(
                const Center(
                  child: CupertinoActivityIndicator(
                    radius: 20,
                  ),
                ),
                barrierDismissible: false,
              );
            },
            onPageFinished: (String url) {
              debugPrint('✅ Page finished loading: $url');
              // ซ่อน Loading indicator เมื่อโหลดหน้าเว็บเสร็จสิ้น
              Future.delayed(const Duration(seconds: 1), () {
                if (Get.isDialogOpen!) {
                  Get.back();
                }
              });
            },
            onWebResourceError: (WebResourceError error) {
              debugPrint('❌ WebView error:');
              debugPrint('  code: ${error.errorCode}');
              debugPrint('  type: ${error.errorType}');
              debugPrint('  description: ${error.description}');
              // ซ่อน Loading indicator หากเกิดข้อผิดพลาด
              if (Get.isDialogOpen!) {
                Get.back();
              }
              debugPrint('WebResourceError: ${error.description}');
            },
          ),
        )
        ..setBackgroundColor(ThemeConfig.primaryColor)
        ..loadRequest(Uri.parse(url))
        ..setOnConsoleMessage((JavaScriptConsoleMessage consoleMessage) {
          debugPrint('== JS == ${consoleMessage.level.name}: ${consoleMessage.message}');
        })
        ..addJavaScriptChannel(
          'FlutterCallback',
          onMessageReceived: (JavaScriptMessage message) {
            Get.back();
          },
        );
    }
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
