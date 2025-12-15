import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/password/controllers/password_controller.dart';
import 'package:rankdmeesuk/app/shared/widgets/button/x_button.dart';
import 'package:rankdmeesuk/app/shared/widgets/text/x_text_form_field.dart';

class ForgotPasswordVerifyPincodeView extends GetView<PasswordController> {
  const ForgotPasswordVerifyPincodeView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back_ios, size: 25.w, color: Colors.white),
        ),
        title: Text('ยืนยัน OTP',
            style: TextStyle(fontSize: 16.sp, fontFamily: ThemeConfig.PROMPT_REGULAR, color: Colors.white)),
        centerTitle: true,
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'กรุณากรอก PIN เพื่อยืนยันตัวตน',
              textAlign: TextAlign.left,
              style: TextStyle(fontFamily: ThemeConfig.PROMPT_BOLD, fontSize: 14.sp),
            ),
            SizedBox(height: 20),
            XTextFormField(
              label: '',
              controller: controller.pinCodeController,
              inputType: XInputType.Number,
              textAlign: TextAlign.center,
              fontSize: 16,
            ),
            SizedBox(height: 30),
            XButton(
              btnName: 'ยืนยัน',
              fontSize: 16,
              backgroundColor: ThemeConfig.primaryColor,
              minWidth: 0.9.sw,
              onPressed: () async {
                controller.verifyPinCode(context, controller.pinCodeController.text.trim());
              },
            ),
          ],
        ),
      ),
    );
  }
}
