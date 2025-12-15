class Menu {
  Menu({
    this.id,
    this.name,
    this.type,
    this.icon,
    this.subicon,
    this.linkUrl,
    this.position,
  });

  Menu.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    type = json['type'];
    icon = json['icon'];
    subicon = json['subicon'];
    linkUrl = json['linkUrl'];
    position = json['position'];
  }
  String? id;
  String? name;
  String? type;
  String? icon;
  String? subicon;
  String? linkUrl;
  String? position;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['type'] = type;
    map['icon'] = icon;
    map['subicon'] = subicon;
    map['linkUrl'] = linkUrl;
    map['position'] = position;
    return map;
  }
}
