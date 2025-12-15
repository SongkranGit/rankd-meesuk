class ChangePasswordRequest {
  ChangePasswordRequest({
    this.memberId,
    this.memberPasswordN,
    this.token,
    this.pinCode,
  });

  ChangePasswordRequest.fromJson(dynamic json) {
    memberId = json['member_id'];
    memberPasswordN = json['member_password_n'];
    token = json['token'];
    pinCode = json['pin_code'];
  }
  String? memberId;
  String? memberPasswordN;
  String? token;
  String? pinCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['member_id'] = memberId;
    map['member_password_n'] = memberPasswordN;
    map['token'] = token;
    map['pin_code'] = pinCode;
    return map;
  }
}
