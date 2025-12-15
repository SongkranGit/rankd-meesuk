import 'package:rankdmeesuk/app/modules/notification/models/notification_info.dart';

class NotificationListResponse {
  final List<NotificationInfo> notificationList;

  NotificationListResponse({required this.notificationList});

  factory NotificationListResponse.fromJson(List<dynamic> parsedJson) {
    List<NotificationInfo> list = <NotificationInfo>[];
    list = parsedJson.map((i) => NotificationInfo.fromJson(i)).toList();
    return NotificationListResponse(
      notificationList: list,
    );
  }
}
