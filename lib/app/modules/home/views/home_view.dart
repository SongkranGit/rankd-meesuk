import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/home/bindings/home_webview_binding.dart';
import 'package:rankdmeesuk/app/modules/home/views/home_webview_view.dart';
import 'package:rankdmeesuk/app/modules/main/controllers/main_controller.dart';
import 'package:rankdmeesuk/app/shared/widgets/button/x_button.dart';
import 'package:rankdmeesuk/app/shared/widgets/header/app_header.dart';
import 'package:rankdmeesuk/app/shared/widgets/text/x_text_widget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../main/models/menu.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  final String url = "https://www.ddc.moph.go.th/uploads/publish/1639820241113090606.pdf";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => SmartRefresher(
          onRefresh: (() async {
            await controller.onRefresh();
          }),
          key: controller.refreshKey,
          controller: controller.refreshController,
          header: WaterDropMaterialHeader(
            color: Colors.white,
            backgroundColor: ThemeConfig.primaryButtonColor,
          ),
          child: buildBody(context),
        ),
      ),
    );
  }

  Widget buildBody(BuildContext context) {
    controller.isLoading.value;
    return Container(
      height: !Platform.isIOS ? MediaQuery.of(context).size.height - 70.h : MediaQuery.of(context).size.height + 70.h,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        gradient: ThemeConfig.backgroundLinearGradient,
      ),
      child: Column(
        children: [
          AppHeader(),
          buildMemberInfo(context),
          buildMainMenus(),
        ],
      ),
    );
  }

  Widget buildMemberInfo(BuildContext context) {
    return Container(
        width: double.infinity,
        margin: EdgeInsets.all(20),
        padding: EdgeInsets.only(top: 10, bottom: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  ...buildMemberProfile(),
                  SizedBox(height: 10),
                  XTextWidget(
                    text: 'ทำแบบประเมินไปแล้ว',
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: 10),
                  CircularPercentIndicator(
                    radius: 80.0,
                    lineWidth: 20.0,
                    animation: true,
                    percent: ((controller.member.value?.examPercent ?? 0.00) / 100.0).toDouble(),
                    circularStrokeCap: CircularStrokeCap.round,
                    progressColor: Colors.green,
                    center: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              XTextWidget(
                                text: '${controller.member.value?.examPercent ?? '0'}',
                                fontSize: 28,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF25AAC2),
                              ),
                              XTextWidget(
                                text: '%',
                                fontSize: 28,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF25AAC2),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  XButton(
                    btnName: 'ทำแบบประเมิน',
                    padding: 10,
                    radius: 10,
                    minWidth: 180,
                    onPressed: () {
                      Get.find<MainController>().setSelectedBottomMenu(Menu(
                        name: 'แบบประเมิน',
                        type: 'WEBVIEW',
                      ));
                    },
                  ),
                  SizedBox(height: 10),
                ],
              ),
            ),
            SizedBox(height: 10),
            Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 340),
                child: RichText(
                  textAlign: TextAlign.start, // 👈 กำหนดการจัดวางกลาง
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey,
                    ),
                    children: [
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: Icon(Icons.info, size: 18, color: Colors.grey),
                      ),
                      TextSpan(
                        text: " ผลการประเมินตนเองนี้เป็นเพียงคำแนะนำเบื้องต้น ไม่ใช่คำวินิจฉัยทางการแพทย์\n",
                        style: TextStyle(fontWeight: FontWeight.normal, fontSize: 9),
                      ),
                      TextSpan(
                        text:
                            "     This self-assessment is for preliminary guidance only and is not a medical diagnosis.",
                        style: TextStyle(fontStyle: FontStyle.normal, fontSize: 8),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 5),
            Center(
              child: InkWell(
                  onTap: _launchUrl,
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(fontSize: 9, color: Colors.white),
                      children: [
                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: Icon(Icons.info, size: 20, color: Colors.white),
                        ),
                        TextSpan(
                          text: " แหล่งที่มาของข้อมูล : ",
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.blueAccent,
                          ),
                        ),
                        TextSpan(
                          text: "กรมควมคุมโรค",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.blueAccent,
                          ),
                        ),
                      ],
                    ),
                  )),
            )
          ],
        ));
  }

  List<Widget> buildMemberProfile() {
    String fullName =
        '${controller.member.value?.memberFirstname ?? ''} ${controller.member.value?.memberLastname ?? ''} ';
    return [
      XTextWidget(
        text: fullName,
        fontSize: 20,
        fontWeight: FontWeight.w500,
      ),
    ];
  }

  Widget buildMainMenus() {
    return Padding(
      padding: const EdgeInsets.only(left: 20, top: 20),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(controller.mainMenus.length, (index) {
            Menu menu = controller.mainMenus[index];
            return buildMenuItem(menu);
          }),
        ),
      ),
    );
  }

  Widget buildMenuItem(Menu menu) {
    return GestureDetector(
      onTap: () {
        if (menu.type == 'WEBVIEW' && menu.name == 'สรุปผลภาพรวม' ||
            menu.type == 'WEBVIEW' && menu.name == 'ผลประเมินรายบุคคล' ||
            menu.type == 'WEBVIEW' && menu.name == 'ช่องทางการติดต่อ') {
          String? linkUrl = "";
          if (menu.linkUrl != null &&
              menu.linkUrl!.contains("profile/dashboard") &&
              controller.member != null &&
              controller.member.value?.memberIdcard != null) {
            linkUrl = menu.linkUrl.toString() + "/" + controller.member.value!.memberIdcard!;
          } else {
            linkUrl = menu.linkUrl;
          }

          Get.to(
            () => HomeWebviewView(),
            binding: HomeWebviewBinding(),
            transition: Transition.rightToLeft,
            arguments: {
              'url': linkUrl,
              'title': menu.name,
            },
          );
        } else {
          Get.find<MainController>().setSelectedBottomMenu(menu);
        }
      },
      child: Container(
        height: 120.h,
        width: 100.w,
        margin: EdgeInsets.only(right: 5),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.white,
              ),
              child: CachedNetworkImage(
                height: 55.h,
                width: 60.h,
                imageUrl: menu.icon ?? '',
                fit: BoxFit.cover,
                errorWidget: (context, url, error) => Icon(
                  Icons.image,
                  size: 70.h,
                  color: Colors.grey,
                ),
              ),
            ),
            SizedBox(height: 10),
            XTextWidget(
              text: menu.name ?? '',
              fontSize: 12,
              fontWeight: FontWeight.w500,
              textAlign: TextAlign.center,
              color: Colors.white,
              maxLines: 2,
            )
          ],
        ),
      ),
    );
  }

  Future<void> _launchUrl() async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception("Could not launch $url");
    }
  }
}
