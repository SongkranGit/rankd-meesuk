import 'package:rankdmeesuk/app/middleware/api/api_response.dart';

class Member extends ApiResponse {
  String? memberId;
  String? memberFirstname;
  String? memberLastname;
  String? memberIdcard;
  String? memberGender;
  String? memberBirthday;
  String? profileWebview;
  num? examPercent;

  Member({
    this.memberId,
    this.memberFirstname,
    this.memberLastname,
    this.memberIdcard,
    this.memberGender,
    this.memberBirthday,
    this.profileWebview,
    this.examPercent,
  });

  Member.fromJson(dynamic json) {
    memberId = json['member_id'];
    memberFirstname = json['member_firstname'];
    memberLastname = json['member_lastname'];
    memberIdcard = json['member_idcard'];
    memberGender = json['member_gender'];
    memberBirthday = json['member_birthday'];
    profileWebview = json['profile_webview'];
    examPercent = json['exam_percent'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['member_id'] = memberId;
    map['member_firstname'] = memberFirstname;
    map['member_lastname'] = memberLastname;
    map['member_idcard'] = memberIdcard;
    map['member_gender'] = memberGender;
    map['member_birthday'] = memberBirthday;
    map['profile_webview'] = profileWebview;
    map['exam_percent'] = examPercent;
    return map;
  }
}
