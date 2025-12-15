import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class ForgotPasswordController extends GetxController {
  late WebViewController webViewController;
  final String url = "https://rankdmeesuk.ddc.moph.go.th/auth_mobile/forgotpassword";

  @override
  void onInit() async {
    super.onInit();
    webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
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
            // ซ่อน Loading indicator เมื่อโหลดหน้าเว็บเสร็จสิ้น
            Future.delayed(const Duration(seconds: 1), () {
              if (Get.isDialogOpen!) {
                Get.back();
              }
            });
          },
          onWebResourceError: (WebResourceError error) {
            // ซ่อน Loading indicator หากเกิดข้อผิดพลาด
            if (Get.isDialogOpen!) {
              Get.back();
            }
            debugPrint('WebResourceError: ${error.description}');
          },
        ),
      )
      ..loadRequest(Uri.parse(url))
      ..addJavaScriptChannel(
        'Toaster',
        onMessageReceived: (JavaScriptMessage message) {},
      )
      ..setOnConsoleMessage((JavaScriptConsoleMessage consoleMessage) {
        debugPrint('== JS == ${consoleMessage.level.name}: ${consoleMessage.message}');
      })
      ..addJavaScriptChannel(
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
