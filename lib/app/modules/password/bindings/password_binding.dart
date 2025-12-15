import 'package:get/get.dart';

import 'package:rankdmeesuk/app/modules/password/controllers/forgot_password_controller.dart';
import 'package:rankdmeesuk/app/modules/password/services/password_service.dart';

import '../controllers/password_controller.dart';

class PasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ForgotPasswordController>(
      () => ForgotPasswordController(),
    );
    Get.lazyPut<PasswordController>(() => PasswordController());
    Get.lazyPut<IPasswordService>(() => PasswordService());
  }
}
