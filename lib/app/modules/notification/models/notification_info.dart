class NotificationInfo {
  NotificationInfo({
    this.notiId,
    this.notiType,
    this.notiName,
    this.notiTime,
    this.notiReference,
    this.notiReaded,
  });

  NotificationInfo.fromJson(dynamic json) {
    notiId = json['noti_id'];
    notiType = json['noti_type'];
    notiName = json['noti_name'];
    notiTime = json['noti_time'];
    notiReference = json['noti_reference'];
    notiReaded = json['noti_readed'];
  }
  String? notiId;
  String? notiType;
  String? notiName;
  String? notiTime;
  String? notiReference;
  int? notiReaded;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['noti_id'] = notiId;
    map['noti_type'] = notiType;
    map['noti_name'] = notiName;
    map['noti_time'] = notiTime;
    map['noti_reference'] = notiReference;
    map['noti_readed'] = notiReaded;
    return map;
  }
}
