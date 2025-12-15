class District {
  String? districtid;
  String? districtcode;
  String? districtname;
  String? amphurid;
  String? provinceid;
  String? geoid;

  District({
    this.districtid,
    this.districtcode,
    this.districtname,
    this.amphurid,
    this.provinceid,
    this.geoid,
  });

  District.fromJson(dynamic json) {
    districtid = json['DISTRICT_ID'];
    districtcode = json['DISTRICT_CODE'];
    districtname = json['DISTRICT_NAME'];
    amphurid = json['AMPHUR_ID'];
    provinceid = json['PROVINCE_ID'];
    geoid = json['GEO_ID'];
  }


  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['DISTRICT_ID'] = districtid;
    map['DISTRICT_CODE'] = districtcode;
    map['DISTRICT_NAME'] = districtname;
    map['AMPHUR_ID'] = amphurid;
    map['PROVINCE_ID'] = provinceid;
    map['GEO_ID'] = geoid;
    return map;
  }
}
