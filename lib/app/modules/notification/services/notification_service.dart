import 'package:dio/dio.dart';
import 'package:rankdmeesuk/app/middleware/api/api_client.dart';
import 'package:rankdmeesuk/app/middleware/api/api_endpoints.dart';
import 'package:rankdmeesuk/app/middleware/api/api_response.dart';
import 'package:rankdmeesuk/app/modules/notification/models/notification_list_response.dart';

abstract class INotificationService {
  Future<NotificationListResponse> fetchNotificationList(String memberId);
  Future<ApiResponse> updateNotificationIsRead(String memberId, String notificationId);
}

class NotificationService implements INotificationService {
  @override
  Future<NotificationListResponse> fetchNotificationList(String memberId) async {
    Response response = await ApiClient().get(ApiEndpoints.NOTIFICATION_LIST.replaceAll("{member_id}", memberId));
    return NotificationListResponse.fromJson(response.data);
  }

  @override
  Future<ApiResponse> updateNotificationIsRead(String memberId, String notificationId) async {
    Map<String, dynamic> request = {
      'noti_id': notificationId,
      'noti_member_id': memberId,
    };
    Response response = await ApiClient().post(ApiEndpoints.NOTIFICATION_READ, data: request);
    return ApiResponse.fromJson(response);
  }
}
