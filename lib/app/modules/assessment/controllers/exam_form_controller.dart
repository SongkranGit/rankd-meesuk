import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/member/models/member.dart';
import 'package:rankdmeesuk/app/modules/member/repositories/member_repository.dart';
import 'package:webview_flutter/webview_flutter.dart';

class ExamFormController extends GetxController {
  final IMemberRepository memberRepository = Get.find();
  RxString memberId = "".obs;
  RxString examUrl = ''.obs;
  late WebViewController webViewController;

  @override
  void onInit() async {
    super.onInit();
    webViewController = WebViewController();
    webViewController.setJavaScriptMode(JavaScriptMode.unrestricted);
    Member? member = memberRepository.getMember();
    if (member != null) {
      memberId(member.memberId);
    }

    if (Get.arguments != null && Get.arguments['exam_url'] != null) {
      examUrl.value = '${Get.arguments['exam_url'] + "?u=" + memberId.value}';
      await webViewController.loadRequest(Uri.parse("https://rankdmeesuk.ddc.moph.go.th/exam/6amdx8w1ua?u=1801"));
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
