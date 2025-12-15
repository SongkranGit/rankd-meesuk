import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/register/controllers/register_officer_controller.dart';

class RegisterOfficerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterOfficerController>(() => RegisterOfficerController());
  }
}
