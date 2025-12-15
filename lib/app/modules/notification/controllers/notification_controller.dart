import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/member/models/member.dart';
import 'package:rankdmeesuk/app/modules/member/repositories/member_repository.dart';
import 'package:rankdmeesuk/app/modules/notification/models/notification_info.dart';
import 'package:rankdmeesuk/app/modules/notification/services/notification_service.dart';

class NotificationController extends GetxController with GetSingleTickerProviderStateMixin {
  final INotificationService notificationService = Get.find();
  final IMemberRepository memberRepository = Get.find();
  RxList<NotificationInfo> notificationInfoList = <NotificationInfo>[].obs;
  RxList<NotificationInfo> notificationInfoListTemp = <NotificationInfo>[].obs;

  RxBool isLoading = false.obs;

  @override
  void onInit() async {
    super.onInit();
    await fetchData();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> fetchData() async {
    try {
      isLoading(true);
      Member? member = memberRepository.getMember();
      if (member != null) {
        await notificationService.fetchNotificationList(member.memberId!).then((response) {
          if (response.notificationList.isNotEmpty) {
            notificationInfoList(response.notificationList);
          }
        });
      }
    } finally {
      isLoading(false);
    }
  }

  Future<void> markNotificationAsRead(String notificationId) async {
    try {
      isLoading(true);
      Member? member = memberRepository.getMember();
      if (member != null) {
        await notificationService.updateNotificationIsRead(member.memberId!, notificationId).then((response) {});
        await fetchData();
      }
    } finally {
      isLoading(false);
    }
  }
}
