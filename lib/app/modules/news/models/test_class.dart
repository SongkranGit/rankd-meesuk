class TestClass {
  TestClass({
    this.param1,
  });

  TestClass.fromJson(dynamic json) {
    param1 = json['param1'];
  }
  String? param1;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['param1'] = param1;
    return map;
  }
}
