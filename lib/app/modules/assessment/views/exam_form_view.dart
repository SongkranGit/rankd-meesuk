import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/assessment/controllers/exam_form_controller.dart';
import 'package:webview_flutter/webview_flutter.dart';

class ExamFormView extends GetView<ExamFormController> {
  const ExamFormView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back_ios, size: 25.w, color: Colors.white),
        ),
        title: Text('แบบประเมิน',
            style: TextStyle(fontSize: 18.sp, fontFamily: ThemeConfig.PROMPT_REGULAR, color: Colors.black45)),
      ),
      body: Obx(() => Center(
            child: WebViewWidget(
              controller: controller.webViewController,
            ),
          )),
    );
  }
}
