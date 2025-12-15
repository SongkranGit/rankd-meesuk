import 'dart:io';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/middleware/api/api_response.dart';
import 'package:rankdmeesuk/app/modules/login/models/auth.dart';
import 'package:rankdmeesuk/app/modules/login/repositories/auth_repository.dart';
import 'package:rankdmeesuk/app/modules/main/bindings/main_binding.dart';
import 'package:rankdmeesuk/app/modules/main/views/main_view.dart';
import 'package:rankdmeesuk/app/modules/member/models/Verity_otp.dart';
import 'package:rankdmeesuk/app/modules/member/models/member.dart';
import 'package:rankdmeesuk/app/modules/member/repositories/member_repository.dart';
import 'package:rankdmeesuk/app/modules/member/services/member_service.dart';
import 'package:rankdmeesuk/app/modules/password/bindings/password_binding.dart';
import 'package:rankdmeesuk/app/modules/password/models/Change_password_request.dart';
import 'package:rankdmeesuk/app/modules/password/models/Password_request.dart';
import 'package:rankdmeesuk/app/modules/password/models/forgot_password_response.dart';
import 'package:rankdmeesuk/app/modules/password/services/password_service.dart';
import 'package:rankdmeesuk/app/modules/password/views/forgot_password_verify_pincode_view.dart';
import 'package:rankdmeesuk/app/modules/password/views/reset_password_view.dart';
import 'package:rankdmeesuk/app/shared/utils/thai_id_validator.dart';

class PasswordController extends GetxController {
  final IAuthRepository authRepository = Get.find();
  final IPasswordService passwordService = Get.find();
  final IMemberRepository memberRepository = Get.find();
  final IMemberService memberService = Get.find();
  final GlobalKey<FormState> resetPasswordFormKey = GlobalKey<FormState>();
  RxBool isLoggedIn = false.obs;
  Rxn<Member> member = Rxn<Member>();
  RxString otpToken = ''.obs;
  RxString refCode = ''.obs;
  RxString memberId = ''.obs;
  RxString pinCode = ''.obs;

  late TextEditingController idCardController;
  late TextEditingController oldPasswordController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;
  late TextEditingController pinCodeController;

  @override
  void onInit() {
    super.onInit();
    idCardController = TextEditingController();
    oldPasswordController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    pinCodeController = TextEditingController();
    this.member(memberRepository.getMember());
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
  }

  Future<void> forgotPassword(BuildContext context) async {
    String? errorMessage = ThaiIdValidator.validate(idCardNumber: idCardController.text.trim());
    if (errorMessage == null) {
      // verify otp
      String memberIdcard = idCardController.text.trim();
      ForgotPasswordResponse response = await passwordService.forgotPassword(memberIdcard);
      if (response.token != null && response.refno != null && response.memberId != null) {
        otpToken(response.token);
        refCode(response.refno);
        memberId(response.memberId);
        Get.to(() => ForgotPasswordVerifyPincodeView(), binding: PasswordBinding());
      }
    } else {
      AwesomeDialog(
        context: context,
        padding: EdgeInsets.only(top: 20.w, left: 25.w, right: 25.w),
        headerAnimationLoop: false,
        dialogType: DialogType.noHeader,
        desc: errorMessage,
        btnOkOnPress: () {},
        dismissOnTouchOutside: true,
        btnOkColor: ThemeConfig.primaryColor,
        btnOkText: 'ตกลง',
      ).show();
    }
  }

  Future<void> resetPassword(BuildContext context) async {
    if (confirmPasswordController.text.trim() != passwordController.text.trim()) {
      AwesomeDialog(
        context: context,
        padding: EdgeInsets.only(top: 20.w, left: 25.w, right: 25.w),
        headerAnimationLoop: false,
        dialogType: DialogType.noHeader,
        desc: 'กรุณาตรวจสอบการยืนยันรหัสผ่าน',
        dismissOnTouchOutside: true,
        btnOkOnPress: () {},
        btnOkColor: ThemeConfig.primaryColor,
        btnOkText: 'ตกลง',
      ).show();
      return;
    } else {
      var changePasswordRequest = ChangePasswordRequest(
        memberId: memberId.value,
        memberPasswordN: passwordController.text.trim(),
        token: otpToken.value,
        pinCode: pinCode.value,
      );
      ApiResponse response = await passwordService.resetPassword(changePasswordRequest);
      if (response.statusCode == HttpStatus.ok) {
        AwesomeDialog(
          context: context,
          padding: EdgeInsets.only(top: 20.w, left: 25.w, right: 25.w),
          headerAnimationLoop: false,
          dialogType: DialogType.noHeader,
          dismissOnTouchOutside: true,
          desc: 'ทำการเปลี่ยนแปลงรหัสผ่านเรียบร้อย',
          btnOkOnPress: () {
            oldPasswordController.text = '';
            confirmPasswordController.text = '';
            Get.close(3);
          },
          btnOkColor: ThemeConfig.primaryColor,
          btnOkText: 'ตกลง',
        ).show();
      } else {
        AwesomeDialog(
          context: context,
          padding: EdgeInsets.only(top: 20.w, left: 25.w, right: 25.w),
          headerAnimationLoop: false,
          dialogType: DialogType.noHeader,
          desc: response.message,
          btnOkOnPress: () {},
          dismissOnTouchOutside: true,
          btnOkColor: ThemeConfig.primaryColor,
          btnOkText: 'ตกลง',
        ).show();
      }
    }
  }

  Future<void> changePassword(BuildContext context) async {
    if (!resetPasswordFormKey.currentState!.validate()) {
      return;
    } else {
      if (confirmPasswordController.text.trim() != passwordController.text.trim()) {
        AwesomeDialog(
          context: context,
          padding: EdgeInsets.only(top: 20.w, left: 25.w, right: 25.w),
          headerAnimationLoop: false,
          dialogType: DialogType.noHeader,
          desc: 'กรุณาตรวจสอบการยืนยันรหัสผ่าน',
          btnOkOnPress: () {},
          dismissOnTouchOutside: true,
          btnOkColor: ThemeConfig.primaryColor,
          btnOkText: 'ตกลง',
        ).show();
        return;
      } else {
        ApiResponse response = await passwordService.changePassword(PasswordRequest(
            memberIdcard: member.value?.memberIdcard ?? '',
            memberPasswordO: oldPasswordController.text.trim(),
            memberPasswordN: passwordController.text.trim(),
            memberPasswordC: confirmPasswordController.text.trim()));
        if (response.statusCode == HttpStatus.ok) {
          AwesomeDialog(
            context: context,
            padding: EdgeInsets.only(top: 20.w, left: 25.w, right: 25.w),
            headerAnimationLoop: false,
            dialogType: DialogType.noHeader,
            dismissOnTouchOutside: true,
            desc: 'ทำการเปลี่ยนแปลงรหัสผ่านเรียบร้อย',
            btnOkOnPress: () {
              oldPasswordController.text = '';
              confirmPasswordController.text = '';
              Get.back();
            },
            btnOkColor: ThemeConfig.primaryColor,
            btnOkText: 'ตกลง',
          ).show();
        } else {
          AwesomeDialog(
            context: context,
            padding: EdgeInsets.only(top: 20.w, left: 25.w, right: 25.w),
            headerAnimationLoop: false,
            dialogType: DialogType.noHeader,
            dismissOnTouchOutside: true,
            desc: response.message,
            btnOkOnPress: () {},
            btnOkColor: ThemeConfig.primaryColor,
            btnOkText: 'ตกลง',
          ).show();
        }
      }
    }
  }

  Future<void> verifyOTP(BuildContext context) async {
    if (pinCodeController.text.isNotEmpty) {
      ApiResponse response = await memberService.verifyOTP(
          VerityOtp(memberId: memberId.value, token: otpToken.value, pinCode: pinCodeController.text.trim()));
      if (response.statusCode == HttpStatus.ok) {
        Auth? auth = authRepository.getAuth();
        if (auth != null) {
          auth.isVerifiedOtp = true;
          authRepository.save(auth);
          Get.to(() => MainView(), binding: MainBinding());
        }
      } else {
        AwesomeDialog(
          context: context,
          padding: EdgeInsets.only(top: 20.w, left: 25.w, right: 25.w),
          headerAnimationLoop: false,
          dialogType: DialogType.noHeader,
          desc: response.message,
          btnOkOnPress: () {},
          btnOkColor: ThemeConfig.primaryColor,
          btnOkText: 'ตกลง',
        ).show();
      }
    } else {
      AwesomeDialog(
        context: context,
        padding: EdgeInsets.only(top: 20.w, left: 25.w, right: 25.w),
        headerAnimationLoop: false,
        dialogType: DialogType.noHeader,
        desc: 'กรุณากรอก PIN',
        btnOkOnPress: () {},
        btnOkColor: ThemeConfig.primaryColor,
        btnOkText: 'ตกลง',
      ).show();
    }
  }

  void verifyPinCode(BuildContext context, String pin) {
    if (pin == pinCodeController.text) {
      this.pinCode(pin);
      Get.to(() => ResetPasswordView());
    } else {
      AwesomeDialog(
        context: context,
        padding: EdgeInsets.only(top: 20.w, left: 25.w, right: 25.w),
        headerAnimationLoop: false,
        dialogType: DialogType.noHeader,
        desc: 'กรุณาตรวจสอบการรหัส PIN',
        dismissOnTouchOutside: true,
        btnOkOnPress: () {},
        btnOkColor: ThemeConfig.primaryColor,
        btnOkText: 'ตกลง',
      ).show();
    }
  }
}
