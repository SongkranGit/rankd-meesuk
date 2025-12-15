class VerityOtp {
  String? token;
  String? memberId;
  String? pinCode;

  VerityOtp({
    this.token,
    this.memberId,
    this.pinCode,
  });

  VerityOtp.fromJson(dynamic json) {
    token = json['token'];
    memberId = json['memberId'];
    pinCode = json['pinCode'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['token'] = token;
    map['memberId'] = memberId;
    map['pinCode'] = pinCode;
    return map;
  }
}
