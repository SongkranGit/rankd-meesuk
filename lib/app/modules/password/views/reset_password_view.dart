import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/password/controllers/password_controller.dart';
import 'package:rankdmeesuk/app/shared/widgets/button/x_button.dart';
import 'package:rankdmeesuk/app/shared/widgets/text/x_text_form_field.dart';

class ResetPasswordView extends GetView<PasswordController> {
  const ResetPasswordView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back_ios, size: 25.w, color: Colors.white),
        ),
        title: Text('ตั้งค่ารหัสผ่านใหม่',
            style: TextStyle(fontSize: 16.sp, fontFamily: ThemeConfig.PROMPT_REGULAR, color: Colors.white)),
        centerTitle: true,
      ),
      body: buildBody(context),
    );
  }

  Widget buildBody(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            'กรุณาตั้งรหัสผ่านใหม่',
            textAlign: TextAlign.left,
            style: TextStyle(fontFamily: ThemeConfig.PROMPT_REGULAR, fontSize: 13.sp),
          ),
          SizedBox(height: 20),
          XTextFormField(
            label: 'รหัสผ่าน',
            controller: controller.passwordController,
            inputType: XInputType.Password,
            fontSize: 12,
          ),
          SizedBox(height: 10),
          XTextFormField(
            label: 'ยืนยันรหัสผ่าน',
            controller: controller.confirmPasswordController,
            inputType: XInputType.ConfirmPassword,
            fontSize: 12,
          ),
          SizedBox(height: 20),
          XButton(
            btnName: 'ยืนยัน',
            fontSize: 16,
            backgroundColor: ThemeConfig.primaryColor,
            minWidth: 0.9.sw,
            onPressed: () async {
              await controller.resetPassword(context);
            },
          ),
        ],
      ),
    );
  }
}
