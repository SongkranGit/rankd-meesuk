import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/assessment/controllers/assessment_controller.dart';
import 'package:rankdmeesuk/app/modules/home/controllers/home_controller.dart' show HomeController;
import 'package:rankdmeesuk/app/modules/knowledge/controllers/knowledge_controller.dart';
import 'package:rankdmeesuk/app/modules/login/bindings/login_binding.dart';
import 'package:rankdmeesuk/app/modules/login/repositories/auth_repository.dart';
import 'package:rankdmeesuk/app/modules/login/views/login_view.dart';
import 'package:rankdmeesuk/app/shared/widgets/text/x_text_widget.dart';
import 'package:rankdmeesuk/gen/assets.gen.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../config/theme_config.dart';
import '../../../modules/notification/bindings/notification_binding.dart';
import '../../../modules/notification/views/notification_view.dart';
import '../dialog/x_alert_confirm_dialog.dart';

class CommonHeader extends StatelessWidget {
  final String title;
  final VoidCallback onPressQrcode;

  const CommonHeader({super.key, required this.title, required this.onPressQrcode});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(15, 40.h, 15, 0),
      decoration: BoxDecoration(color: Colors.transparent),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Image.asset(
                    Assets.images.rankdLogo.path,
                  ),
                  SizedBox(width: 10),
                  Image.asset(
                    Assets.images.rankdLogo2.path,
                  ),
                ],
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      XAlertConfirmDialog.dialog(
                        context: context,
                        titleColor: ThemeConfig.primaryTextColor,
                        title: 'คุณต้องการออกจากระบบใช่หรือไม่',
                        subTitleColor: ThemeConfig.primaryTextColor,
                        isPreventCloseDialog: true,
                        onOK: () async {
                          IAuthRepository authRepository = Get.find();
                          await authRepository.delete();
                          await Get.delete<HomeController>();
                          await Get.delete<KnowledgeController>();
                          await Get.delete<AssessmentController>();
                          Get.offAll(LoginView(), binding: LoginBinding(), transition: Transition.fade);
                        },
                        okText: 'ตกลง',
                        okButtonColor: ThemeConfig.primaryTextColor,
                        cancelText: 'ยกเลิก',
                        onCancel: () async {},
                      );
                    },
                    child: SvgPicture.asset(Assets.icons.iconExit),
                  ),
                  SizedBox(width: 15),
                  GestureDetector(
                    onTap: () {
                      Get.to(
                        () => NotificationView(),
                        binding: NotificationBinding(),
                        transition: Transition.rightToLeft,
                      );
                    },
                    child: SvgPicture.asset(Assets.icons.iconNotification),
                  ),
                ],
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              XTextWidget(
                text: title,
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
              if (title == "แบบประเมิน") ...{
                GestureDetector(
                  onTap: () async {
                    await _launchUrl();
                  },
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
                            color: Colors.white,
                          ),
                        ),
                        TextSpan(
                          text: "กรมควมคุมโรค",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.yellow,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              }
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _launchUrl() async {
    var url = "https://www.ddc.moph.go.th/uploads/publish/1639820241113090606.pdf";
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception("Could not launch $url");
    }
  }
}
