import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';

import '../controllers/about_controller.dart';

class AboutView extends GetView<AboutController> {
  const AboutView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('เกี่ยวกับคณะทำงาน',
              style: TextStyle(fontSize: 16.sp, fontFamily: ThemeConfig.PROMPT_REGULAR, color: Colors.white)),
          centerTitle: true,
          leading: GestureDetector(
            onTap: () => Get.back(),
            child: Icon(Icons.arrow_back_ios, size: 25.w, color: Colors.white),
          ),
        ),
        body: Obx(
          () => Container(
            padding: const EdgeInsets.all(10),
            child: SingleChildScrollView(
              child: Html(
                data: controller.information.value?.infoAbout ?? '',
              ),
            ),
          ),
        ));
  }
}
