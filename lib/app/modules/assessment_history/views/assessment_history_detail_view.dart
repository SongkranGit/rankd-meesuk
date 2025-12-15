import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../controllers/assessment_history_controller.dart';

class AssessmentHistoryDetailView extends GetView<AssessmentHistoryController> {
  const AssessmentHistoryDetailView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    String examHistoryUrl = Get.arguments['examHistoryUrl'];
    controller.webViewController.loadRequest(Uri.parse(examHistoryUrl));
    return Scaffold(
      appBar: AppBar(
        title: Text('รายละเอียดการประเมิน',
            style: TextStyle(fontSize: 16.sp, fontFamily: ThemeConfig.PROMPT_REGULAR, color: Colors.white)),
        centerTitle: true,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back_ios, size: 25.w, color: Colors.white),
        ),
      ),
      body: Center(
          child: WebViewWidget(
        controller: controller.webViewController,
      )),
    );
  }
}
