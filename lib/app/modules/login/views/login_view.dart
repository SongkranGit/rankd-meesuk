import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/password/bindings/password_binding.dart';
import 'package:rankdmeesuk/app/modules/password/views/forgot_password_view.dart';
import 'package:rankdmeesuk/app/modules/register/bindings/register_binding.dart';
import 'package:rankdmeesuk/app/modules/register/views/register_view.dart';
import 'package:rankdmeesuk/app/shared/widgets/button/x_button.dart';
import 'package:rankdmeesuk/app/shared/widgets/text/login_text_field.dart';
import 'package:rankdmeesuk/app/shared/widgets/text/x_text_widget.dart';
import 'package:rankdmeesuk/gen/assets.gen.dart';

import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => LoadingOverlay(
          isLoading: controller.isLoading.value,
          opacity: 0.1,
          progressIndicator: SpinKitFadingFour(
            color: ThemeConfig.primaryColor,
            size: 50.0,
          ),
          child: Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(gradient: ThemeConfig.backgroundLinearGradient),
            child: buildBody(context),
          ),
        ),
      ),
    );
  }

  Widget buildBody(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(top: 60.h),
            height: 100,
            child: Image.asset(Assets.images.rankdLogoLarge.path),
          ),
          buildLoginForm(context),
          SizedBox(height: 10),
          buildNoteMessage()
        ],
      ),
    );
  }

  Widget buildNoteMessage() {
    return Container(
      margin: EdgeInsets.only(top: 10, left: 20, right: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          XTextWidget(
            text: '* การเข้าสู่ระบบ',
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
          XTextWidget(
            text: '- ประชาชน : ใช้เลขบัตรประชาชน (ชื่อผู้ใช้) และ \n   เลขท้าย 6 หลักของเลขบัตร (รหัสผ่าน) \n' +
                '- เจ้าหน้าที่ : ใช้รหัสหน่วยงานเป็นทั้งชื่อผู้ใช้และรหัสผ่าน',
            fontSize: 12,
            color: Colors.white,
            textAlign: TextAlign.left,
          ),
        ],
      ),
    );
  }

  Widget buildLoginForm(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: <BoxShadow>[
          BoxShadow(color: Colors.black12, blurRadius: 20.0, offset: Offset(0.0, 0.70)),
        ],
        color: Colors.white,
      ),
      padding: EdgeInsets.only(left: 20, right: 20, bottom: 20),
      margin: EdgeInsets.only(left: 20, right: 20),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.only(top: 20, bottom: 10),
            child: SizedBox(
              height: 60,
              child: Image.asset(
                Assets.images.rankdLogoLargeText.path,
              ),
            ),
          ),
          LoginTextField(
            label: 'ชื่อผู้ใช้งาน',
            inputType: LoginInputType.Number,
            controller: controller.idCardController,
            errorMessage: controller.validateIdCardErrorMsg.value,
            onClearErrorMessage: () {
              controller.validateIdCardErrorMsg('');
            },
          ),
          SizedBox(height: 10.h),
          LoginTextField(
            label: 'รหัสผ่าน',
            inputType: LoginInputType.Password,
            controller: controller.passwordController,
            errorMessage: controller.validatePasswordErrorMsg.value,
            onClearErrorMessage: () {
              controller.validatePasswordErrorMsg('');
            },
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: TextButton(
                  onPressed: () {
                    Get.to(() => ForgotPasswordView(), binding: PasswordBinding(), transition: Transition.fadeIn);
                  },
                  child: Text('ลืมรหัสผ่าน?',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontFamily: ThemeConfig.PROMPT_REGULAR,
                        color: ThemeConfig.primaryColor,
                      ))),
            ),
          ),
          SizedBox(height: 10.h),
          XButton(
            btnName: 'เข้าสู่ระบบ',
            fontSize: 16,
            backgroundColor: ThemeConfig.primaryButtonColor,
            minWidth: 0.8.sw,
            radius: ThemeConfig.borderRadius,
            onPressed: () async {
              await controller.login(context);
            },
          ),
          SizedBox(height: 10.h),
          XButton(
            btnName: 'ลงทะเบียนใช้งาน',
            minWidth: 0.8.sw,
            fontSize: 16,
            backgroundColor: ThemeConfig.primaryColor,
            radius: ThemeConfig.borderRadius,
            onPressed: () {
              Get.to(() => RegisterView(), binding: RegisterBinding(), transition: Transition.fade);
            },
          ),
          SizedBox(height: 10.h),
        ],
      ),
    );
  }
}
