import 'package:get/get.dart';

import 'package:rankdmeesuk/app/modules/login/repositories/auth_repository.dart';
import 'package:rankdmeesuk/app/modules/member/services/member_service.dart';
import 'package:rankdmeesuk/app/modules/register/controllers/register_officer_controller.dart';

import '../controllers/register_controller.dart';

class RegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterOfficerController>(
      () => RegisterOfficerController(),
    );
    Get.lazyPut<RegisterController>(() => RegisterController());
    Get.lazyPut<IMemberService>(() => MemberService());
    Get.lazyPut<IAuthRepository>(() => AuthRepository());
  }
}
