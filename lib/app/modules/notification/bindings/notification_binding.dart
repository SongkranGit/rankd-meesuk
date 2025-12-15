import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/notification/services/notification_service.dart';

import '../controllers/notification_controller.dart';

class NotificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NotificationController>(() => NotificationController());
    Get.lazyPut<INotificationService>(() => NotificationService());
  }
}
