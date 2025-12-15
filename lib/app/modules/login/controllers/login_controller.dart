import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/login/models/auth.dart';
import 'package:rankdmeesuk/app/modules/login/models/login_response.dart';
import 'package:rankdmeesuk/app/modules/login/repositories/auth_repository.dart';
import 'package:rankdmeesuk/app/modules/main/bindings/main_binding.dart';
import 'package:rankdmeesuk/app/modules/main/views/main_view.dart';
import 'package:rankdmeesuk/app/modules/member/models/member.dart';
import 'package:rankdmeesuk/app/modules/member/repositories/member_repository.dart';
import 'package:rankdmeesuk/app/modules/member/services/member_service.dart';
import 'package:rankdmeesuk/app/modules/staff/bindings/staff_binding.dart';
import 'package:rankdmeesuk/app/modules/staff/views/staff_view.dart';

import '../service/login_service.dart';

class LoginController extends GetxController {
  final IMemberService memberService = Get.find();
  final ILoginService authService = Get.find();
  final IAuthRepository authRepository = Get.find();
  final IMemberRepository memberRepository = Get.find();
  late TextEditingController idCardController;
  late TextEditingController passwordController;
  RxString validateIdCardErrorMsg = "".obs;
  RxString validatePasswordErrorMsg = "".obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    idCardController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    idCardController.dispose();
    passwordController.dispose();
  }

  bool validate() {
    validateIdCardErrorMsg('');
    validatePasswordErrorMsg('');
    String? idCardErrorMsg = idCardController.text.isEmpty ? "กรุณาระบุชื่อผู้ใช้งาน" : null;
    String? passwordErrorMsg = passwordController.text.isEmpty ? "กรุณาระบุรหัสผ่าน" : null;
    if (idCardErrorMsg != null) {
      validateIdCardErrorMsg(idCardErrorMsg);
    }
    if (passwordErrorMsg != null) {
      validatePasswordErrorMsg(passwordErrorMsg);
    }
    return idCardErrorMsg == null && passwordErrorMsg == null;
  }

  Future<void> login(BuildContext context) async {
    bool isValid = validate();
    if (isValid) {
      try {
        isLoading(true);
        LoginResponse? response = await authService.login(idCardController.text, passwordController.text);
        if (response != null && response.status != null && response.status!) {
          clareInputText();
          if (response.userType == 'staff') {
            await deleteAuth();
            Get.to(() => StaffView(), binding: StaffBinding(), arguments: {
              "token": response.token,
            });
          } else {
            await saveAuth(response.token);
            Member? member = await memberService.getMemberProfile(response.memberIdcard!);
            if (member != null) {
              await memberRepository.save(member!);
            }
            Get.offAll(() => MainView(), binding: MainBinding());
          }
        } else {
          AwesomeDialog(
            context: context,
            padding: EdgeInsets.only(top: 20.w, left: 25.w, right: 25.w),
            headerAnimationLoop: false,
            dialogType: DialogType.noHeader,
            desc: 'ชื่อผู้ใช้งานหรือรหัสผ่านไม่ถูกต้อง',
            btnOkOnPress: () {},
            btnOkColor: ThemeConfig.primaryColor,
            btnOkText: 'ตกลง',
          ).show();
        }
      } catch (e) {
        print(e);
      } finally {
        isLoading(false);
      }
    }
  }

  Future<void> saveAuth(String token) async {
    Auth? auth = authRepository.getAuth();
    auth ??= Auth();
    auth.isLoggedIn = true;
    auth.token = token;
    await authRepository.save(auth);
  }

  Future<void> deleteAuth() async {
    await authRepository.delete();
  }

  clareInputText() {
    idCardController.text = '';
    passwordController.text = '';
  }
}
