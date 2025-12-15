import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/login/repositories/auth_repository.dart';
import 'package:webview_flutter/webview_flutter.dart';

class StaffController extends GetxController {
  final IAuthRepository authRepository = Get.find();
  late WebViewController webViewController = WebViewController();
  RxString url = "".obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments['token'] != null) {
      url.value = "https://rankdmeesuk.ddc.moph.go.th/staff_mobile?token=%s".replaceAll('%s', Get.arguments['token']);
    }

    webViewController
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
      ..loadRequest(Uri.parse(url.value))
      ..addJavaScriptChannel(
        'FlutterCallback',
        onMessageReceived: (JavaScriptMessage message) {
          Get.back();
        },
      )
      ..setOnConsoleMessage((JavaScriptConsoleMessage consoleMessage) {
        debugPrint('== JS == ${consoleMessage.level.name}: ${consoleMessage.message}');
      });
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
