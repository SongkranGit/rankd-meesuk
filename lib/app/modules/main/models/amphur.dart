class Amphur {
  String? amphurid;
  String? amphurcode;
  String? amphurname;
  String? geoid;
  String? provinceid;

  Amphur({
    this.amphurid,
    this.amphurcode,
    this.amphurname,
    this.geoid,
    this.provinceid,
  });

  Amphur.fromJson(dynamic json) {
    amphurid = json['AMPHUR_ID'];
    amphurcode = json['AMPHUR_CODE'];
    amphurname = json['AMPHUR_NAME'];
    geoid = json['GEO_ID'];
    provinceid = json['PROVINCE_ID'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['AMPHUR_ID'] = amphurid;
    map['AMPHUR_CODE'] = amphurcode;
    map['AMPHUR_NAME'] = amphurname;
    map['GEO_ID'] = geoid;
    map['PROVINCE_ID'] = provinceid;
    return map;
  }
}
