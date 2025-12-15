import 'package:rankdmeesuk/app/middleware/api/api_response.dart';

class MemberSignupResponse extends ApiResponse {
  bool? status;
  String? token;
  String? refno;
  String? memberId;

  MemberSignupResponse(
    int? statusCode,
    String? message, {
    this.status,
    this.token,
    this.refno,
    this.memberId,
  });

  MemberSignupResponse.fromJson(dynamic json) {
    var data = json.data;
    statusCode = json.statusCode;
    this.message = data['message'] != null ? data['message'].toString() : '';
    status = data['status'] ?? false;
    token = data['token'];
    refno = data['refno'];
    memberId = data['member_id'] != null ? data['member_id'].toString() : '';
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['token'] = token;
    map['refno'] = refno;
    map['member_id'] = memberId;
    return map;
  }
}
