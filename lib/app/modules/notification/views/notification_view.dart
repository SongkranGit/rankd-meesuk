import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/notification/models/notification_info.dart';
import 'package:rankdmeesuk/app/shared/utils/datetime/datetime_util.dart';
import 'package:rankdmeesuk/app/shared/widgets/text/x_text_widget.dart';

import '../controllers/notification_controller.dart';

class NotificationView extends GetView<NotificationController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
            onPressed: () {
              Get.back();
            },
          ),
          centerTitle: true,
          title: XTextWidget(
            text: 'ข้อความแจ้งเตือน',
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        body: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          decoration: BoxDecoration(gradient: ThemeConfig.backgroundLinearGradient),
          child: Column(
            children: [
              Expanded(
                child: buildNotificationList(),
              ),
            ],
          ),
        ));
  }

  Widget buildNotificationList() {
    return Obx(() {
      if (controller.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      }
      return Padding(
        padding: const EdgeInsets.all(20),
        child: ListView.builder(
            itemCount: controller.notificationInfoList.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: buildNotificationLineItem(controller.notificationInfoList[index]),
              );
            }),
      );
    });
  }

  Widget buildNotificationLineItem(NotificationInfo notificationInfo) {
    String notificationDate = DateTimeUtil.convertStringDateToThaiFormat(notificationInfo.notiTime!);
    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: 50.0,
      ),
      child: GestureDetector(
        onTap: () async {
          if (notificationInfo.notiReaded != 1) {
            await controller.markNotificationAsRead(notificationInfo.notiId!);
          }
        },
        child: Card(
          elevation: 3,
          color: notificationInfo.notiReaded != 1 ? Colors.white : Colors.lightGreen,
          margin: const EdgeInsets.only(bottom: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                      text: TextSpan(
                    children: [
                      TextSpan(
                          text: notificationDate,
                          style: TextStyle(
                              fontSize: 12.sp,
                              fontFamily: ThemeConfig.PROMPT_REGULAR,
                              color: notificationInfo.notiReaded != 1 ? ThemeConfig.primaryColor : Colors.white)),
                      TextSpan(
                          text: '\n${notificationInfo.notiName}',
                          style: TextStyle(
                              fontSize: 14.sp,
                              fontFamily: ThemeConfig.PROMPT_REGULAR,
                              color: notificationInfo.notiReaded != 1 ? ThemeConfig.primaryTextColor : Colors.white)),
                    ],
                  ))
                ],
              )),
        ),
      ),
    );
  }
}
