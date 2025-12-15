import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/member/services/member_service.dart';

import '../controllers/login_controller.dart';
import '../service/login_service.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(() => LoginController());
    Get.lazyPut<IMemberService>(() => MemberService());
    Get.lazyPut<ILoginService>(() => LoginService());
  }
}
