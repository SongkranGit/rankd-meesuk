import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/home/controllers/home_webview_controller.dart';

class HomeWebviewBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeWebviewController>(
      () => HomeWebviewController(),
    );
  }
}
