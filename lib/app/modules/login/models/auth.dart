class Auth {
  bool? isLoggedIn;
  String? token;
  bool? isAcceptedConsent;
  bool? isVerifiedOtp;

  Auth({this.isLoggedIn, this.token, this.isAcceptedConsent, this.isVerifiedOtp});

  Auth.fromJson(dynamic json) {
    isLoggedIn = json['isLoggedIn'];
    token = json['token'];
    isAcceptedConsent = json['isAcceptedConsent'];
    isVerifiedOtp = json['isVerifiedOtp'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['isLoggedIn'] = isLoggedIn;
    map['token'] = token;
    map['isAcceptedConsent'] = isAcceptedConsent;
    map['isVerifiedOtp'] = isVerifiedOtp;
    return map;
  }
}
