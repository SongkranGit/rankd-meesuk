class ForgotPasswordResponse {
  ForgotPasswordResponse({
    this.status,
    this.token,
    this.refno,
    this.memberId,
  });

  ForgotPasswordResponse.fromJson(dynamic json) {
    status = json['status'];
    token = json['token'];
    refno = json['refno'];
    memberId = json['member_id'];
  }
  String? status;
  String? token;
  String? refno;
  String? memberId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['token'] = token;
    map['refno'] = refno;
    map['member_id'] = memberId;
    return map;
  }
}
