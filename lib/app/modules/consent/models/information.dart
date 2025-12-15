import 'dart:collection';

import 'package:get/get.dart';
import 'package:rankdmeesuk/app/middleware/api/api_response.dart';

class Information extends ApiResponse {
  Information(
    int? statusCode,
    String? message, {
    this.infoTitle,
    this.infoKeyword,
    this.infoDescription,
    this.infoConsent,
    this.infoAbout,
  });

  Information.fromJson(dynamic json) {
    if (json is LinkedHashMap) {
      message = json['message'];
      infoTitle = json['info_title'];
      infoKeyword = json['info_keyword'];
      infoDescription = json['info_description'];
      infoConsent = json['info_consent'];
      infoAbout = json['info_about'];
    } else {
      var data = json.data;
      statusCode = json.statusCode;
      message = data['message'];
      infoTitle = data['info_title'];
      infoKeyword = data['info_keyword'];
      infoDescription = data['info_description'];
      infoConsent = data['info_consent'];
      infoAbout = data['info_about'];
    }
  }

  String? infoTitle;
  String? infoKeyword;
  String? infoDescription;
  String? infoConsent;
  String? infoAbout;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['info_title'] = infoTitle;
    map['info_keyword'] = infoKeyword;
    map['info_description'] = infoDescription;
    map['info_consent'] = infoConsent;
    map['info_about'] = infoAbout;
    return map;
  }
}
