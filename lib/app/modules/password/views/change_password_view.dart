import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/password/controllers/password_controller.dart';
import 'package:rankdmeesuk/app/shared/widgets/text/x_text_form_field.dart';

class ChangePasswordView extends GetView<PasswordController> {
  const ChangePasswordView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 1,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back_ios, size: 25.w, color: Colors.white),
        ),
        title: Text('ตั้งค่ารหัสผ่านใหม่',
            style: TextStyle(fontSize: 16.sp, fontFamily: ThemeConfig.PROMPT_REGULAR, color: Colors.white)),
        centerTitle: true,
      ),
      body: Container(
        margin: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'กรุณาตั้งรหัสผ่านใหม่',
              style: TextStyle(fontFamily: ThemeConfig.PROMPT_REGULAR, fontSize: 14.sp),
            ),
            SizedBox(height: 10.h),
            buildBody(),
            SizedBox(height: 20.h),
            buildSaveButton(context)
          ],
        ),
      ),
    );
  }

  Widget buildBody() {
    return Container(
      child: Form(
        key: controller.resetPasswordFormKey,
        autovalidateMode: AutovalidateMode.disabled,
        child: Column(
          children: [
            XTextFormField(
              label: 'รหัสผ่านเดิม',
              controller: controller.oldPasswordController,
              inputType: XInputType.Default,
              isRequired: true,
            ),
            SizedBox(height: 10),
            XTextFormField(
              label: 'รหัสผ่านใหม่',
              controller: controller.passwordController,
              inputType: XInputType.Password,
              isRequired: true,
            ),
            SizedBox(height: 10),
            XTextFormField(
              label: 'ยืนยันรหัสผ่าน',
              controller: controller.confirmPasswordController,
              inputType: XInputType.ConfirmPassword,
              isRequired: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildSaveButton(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 45.h,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: ThemeConfig.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30.0),
                ),
              ),
              onPressed: () async {
                await controller.changePassword(context);
              },
              child: Text(
                'บันทึก',
                style: TextStyle(fontSize: 14.sp, fontFamily: ThemeConfig.PROMPT_REGULAR, color: Colors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
