class ApiResponse {
  int? statusCode;
  bool? status;
  String? message;

  ApiResponse({int? statusCode, String? message, String? status});

  ApiResponse.fromJson(dynamic json) {
    statusCode = json.statusCode;
    message = (json.data != null && json.data != '') ? json.data['message'] : '';
    status = (json.data != null && json.data != '') ? json.data['status'] : false;
  }

  Map<String, dynamic> toJson() {
    var map = <String, dynamic>{};
    map['statusCode'] = statusCode;
    map['message'] = message;
    map['status'] = status;
    return map;
  }
}
