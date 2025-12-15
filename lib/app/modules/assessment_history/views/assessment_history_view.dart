import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/assessment_history/models/exam_history.dart';
import 'package:rankdmeesuk/app/modules/assessment_history/views/assessment_history_detail_view.dart';
import 'package:rankdmeesuk/app/shared/utils/datetime/datetime_util.dart';

import '../controllers/assessment_history_controller.dart';

class AssessmentHistoryView extends GetView<AssessmentHistoryController> {
  const AssessmentHistoryView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ประวัติการประเมิน',
            style: TextStyle(fontSize: 16.sp, fontFamily: ThemeConfig.PROMPT_REGULAR, color: Colors.white)),
        centerTitle: true,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back_ios, size: 25.w, color: Colors.white),
        ),
      ),
      body: Column(
        children: [Expanded(child: buildExamHistoryList())],
      ),
    );
  }

  Widget buildExamHistoryList() {
    return Obx(() {
      if (controller.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      }
      return Padding(
        padding: const EdgeInsets.all(10),
        child: ListView.builder(
            itemCount: controller.examHistoryList.length,
            itemBuilder: (context, index) {
              return buildNotificationLineItem(controller.examHistoryList[index]);
            }),
      );
    });
  }

  Widget buildNotificationLineItem(ExamHistory examHistory) {
    String examHistoryDate = DateTimeUtil.convertStringDateToThaiFormat(examHistory.timestamp);
    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: 50.0,
      ),
      child: GestureDetector(
        onTap: () async {
          Get.to(AssessmentHistoryDetailView(), arguments: {"examHistoryUrl": examHistory.historyUrl});
        },
        child: Card(
          elevation: 3,
          color: Colors.white,
          margin: const EdgeInsets.only(bottom: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                      text: TextSpan(
                    children: [
                      TextSpan(
                          text: examHistoryDate,
                          style: TextStyle(
                              fontSize: 12.sp,
                              fontFamily: ThemeConfig.PROMPT_REGULAR,
                              color: ThemeConfig.primaryColor)),
                      TextSpan(
                          text: '\n${examHistory.historyName}',
                          style: TextStyle(
                              fontSize: 14.sp,
                              fontFamily: ThemeConfig.PROMPT_REGULAR,
                              color: ThemeConfig.primaryTextColor)),
                    ],
                  ))
                ],
              )),
        ),
      ),
    );
  }
}
