import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/assessment/controllers/assessment_controller.dart';
import 'package:rankdmeesuk/app/modules/home/controllers/home_controller.dart';
import 'package:rankdmeesuk/app/modules/knowledge/controllers/knowledge_controller.dart';
import 'package:rankdmeesuk/app/modules/login/bindings/login_binding.dart';
import 'package:rankdmeesuk/app/modules/login/repositories/auth_repository.dart';
import 'package:rankdmeesuk/app/modules/login/views/login_view.dart';
import 'package:rankdmeesuk/app/modules/notification/bindings/notification_binding.dart';
import 'package:rankdmeesuk/app/modules/notification/views/notification_view.dart';
import 'package:rankdmeesuk/gen/assets.gen.dart';

import '../../../config/theme_config.dart';
import '../dialog/x_alert_confirm_dialog.dart';

class AppHeader extends StatefulWidget {
  const AppHeader({super.key});

  @override
  State<AppHeader> createState() => _AppHeaderState();
}

class _AppHeaderState extends State<AppHeader> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.transparent),
      child: Padding(
        padding: EdgeInsets.fromLTRB(15, 40.h, 15, 0),
        child: Row(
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
      ),
    );
  }
}
