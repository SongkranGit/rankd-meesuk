import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/login/repositories/auth_repository.dart';
import 'package:rankdmeesuk/app/modules/member/models/job.dart';
import 'package:rankdmeesuk/app/modules/member/repositories/member_repository.dart';
import 'package:rankdmeesuk/app/modules/member/services/member_service.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

class RegisterController extends GetxController {
  final IAuthRepository authRepository = Get.find();
  final IMemberService memberService = Get.find();
  final IMemberRepository memberRepository = Get.find();
  final GlobalKey<FormState> registerFormKey = GlobalKey<FormState>();
  RxBool isLoading = false.obs;
  RxString uploadProfileImageFilePath = ''.obs;
  RxString validateUploadProfileImageErrorMsg = "".obs;
  RxString validateIdCardErrorMsg = "".obs;
  RxList<Job> jobs = <Job>[].obs;
  Rxn<Job?> selectedJob = Rxn<Job>();
  RxString otpToken = ''.obs;
  RxString refCode = ''.obs;
  RxString memberId = ''.obs;

  late WebViewController webViewController;
  final String url = "https://rankdmeesuk.ddc.moph.go.th/auth_mobile";
  final String htmlString =
      '<!DOCTYPE html><html><head><meta name="viewport" content="width=device-width, initial-scale=2"><script type="text/javascript">function add(num1, num2) {var result = num1 + num2; document.getElementById("result").innerHTML = num1 + " + " + num2 + " = " + result;}function callback(){FlutterCallback.postMessage(\'EXAM\');}</script></head><body><p>Hello from Flutter</p><p id="result"></p><button onclick="callback()">OK</button></body></html>';

  @override
  void onInit() async {
    webViewController = WebViewController();
    webViewController.setJavaScriptMode(JavaScriptMode.unrestricted);
    await webViewController.loadRequest(Uri.parse(url));
    //  webViewController.loadHtmlString(htmlString);
    webViewController.addJavaScriptChannel(
      'Toaster',
      onMessageReceived: (JavaScriptMessage message) {},
    );
    webViewController.setOnConsoleMessage((JavaScriptConsoleMessage consoleMessage) {
      debugPrint('== JS == ${consoleMessage.level.name}: ${consoleMessage.message}');
    });
    webViewController.addJavaScriptChannel(
      'FlutterCallback',
      onMessageReceived: (JavaScriptMessage message) async {
        if (message.message == 'LineOALink') {
          await _launchLine('https://lin.ee/oxnrUwf ');
        } else {
          Get.back();
          Get.back();
        }
      },
    );
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {}

  Future<void> _launchLine(String lineUrl) async {
    final Uri lineUri = Uri.parse(lineUrl);
    if (await canLaunchUrl(lineUri)) {
      await launchUrl(lineUri);
    } else {
      // Handle the case where LINE is not installed or the URL cannot be launched
      // For example, display a message to the user or open a web link to download LINE.
      print('Could not launch $lineUrl');
    }
  }
}
