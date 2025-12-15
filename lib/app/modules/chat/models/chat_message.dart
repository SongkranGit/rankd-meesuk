class ChatMessage {
  double? createdAt;
  String? name;
  String? text;

  ChatMessage({
    this.createdAt,
    this.name,
    this.text,
  });

  ChatMessage.fromJson(dynamic json) {
    createdAt = double.parse(json['createdAt'].toString());
    name = json['name'];
    text = json['text'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['createdAt'] = createdAt;
    map['name'] = name;
    map['text'] = text;
    return map;
  }
}
