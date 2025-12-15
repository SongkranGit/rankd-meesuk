class MemberRegisterRequest {
  String? memberFirstname;
  String? memberLastname;
  String? memberTel;
  String? memberIdcard;
  String? memberCareerId;
  String? memberPassword;

  MemberRegisterRequest(
      {this.memberFirstname, this.memberLastname, this.memberTel, this.memberIdcard, this.memberCareerId, this.memberPassword});

  MemberRegisterRequest.fromJson(dynamic json) {
    memberFirstname = json['member_firstname'];
    memberLastname = json['member_lastname'];
    memberTel = json['member_tel'];
    memberIdcard = json['member_idcard'];
    memberCareerId = json['member_career_id'];
    memberPassword = json['member_password'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['member_firstname'] = memberFirstname;
    map['member_lastname'] = memberLastname;
    map['member_tel'] = memberTel;
    map['member_idcard'] = memberIdcard;
    map['member_career_id'] = memberCareerId;
    map['member_password'] = memberPassword;
    return map;
  }
}
