class PasswordRequest {
  PasswordRequest({
    this.memberIdcard,
    this.memberPasswordO,
    this.memberPasswordN,
    this.memberPasswordC,
  });

  PasswordRequest.fromJson(dynamic json) {
    memberIdcard = json['member_idcard'];
    memberPasswordO = json['member_password_o'];
    memberPasswordN = json['member_password_n'];
    memberPasswordC = json['member_password_c'];
  }

  String? memberIdcard;
  String? memberPasswordO;
  String? memberPasswordN;
  String? memberPasswordC;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['member_idcard'] = memberIdcard;
    map['member_password_o'] = memberPasswordO;
    map['member_password_n'] = memberPasswordN;
    map['member_password_c'] = memberPasswordC;
    return map;
  }
}
