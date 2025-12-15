import 'package:rankdmeesuk/app/middleware/api/api_response.dart';

class LoginResponse extends ApiResponse {
  final String userType;
  final String? staffId;
  final String? staffUsername;
  final String token;
  final String? memberId;
  final String? memberIdcard;
  final String? memberFirstname;
  final String? memberLastname;
  final String? memberCareerId;
  final int? examPercent;

  LoginResponse({
    required this.userType,
    this.staffId,
    this.staffUsername,
    required this.token,
    this.memberId,
    this.memberIdcard,
    this.memberFirstname,
    this.memberLastname,
    this.memberCareerId,
    this.examPercent,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      userType: json['user_type'],
      staffId: json['staff_id'],
      staffUsername: json['staff_username'],
      token: json['token'],
      memberId: json['member_id'],
      memberIdcard: json['member_idcard'],
      memberFirstname: json['member_firstname'],
      memberLastname: json['member_lastname'],
      memberCareerId: json['member_career_id'],
      examPercent: json['exam_percent'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_type': userType,
      'staff_id': staffId,
      'staff_username': staffUsername,
      'token': token,
      'member_id': memberId,
      'member_idcard': memberIdcard,
      'member_firstname': memberFirstname,
      'member_lastname': memberLastname,
      'member_career_id': memberCareerId,
      'exam_percent': examPercent,
    };
  }
}
