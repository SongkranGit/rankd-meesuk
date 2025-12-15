class Province {
  String? provinceid;
  String? provincecode;
  String? provincename;
  String? geoid;

  Province({
    this.provinceid,
    this.provincecode,
    this.provincename,
    this.geoid,
  });

  Province.fromJson(dynamic json) {
    provinceid = json['PROVINCE_ID'];
    provincecode = json['PROVINCE_CODE'];
    provincename = json['PROVINCE_NAME'];
    geoid = json['GEO_ID'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['PROVINCE_ID'] = provinceid;
    map['PROVINCE_CODE'] = provincecode;
    map['PROVINCE_NAME'] = provincename;
    map['GEO_ID'] = geoid;
    return map;
  }
}
