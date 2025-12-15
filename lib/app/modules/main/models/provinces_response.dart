import 'package:rankdmeesuk/app/modules/main/models/Province.dart';

class ProvincesResponse {
  final List<Province> provinces;

  ProvincesResponse({required this.provinces});

  factory ProvincesResponse.fromJson(List<dynamic> parsedJson) {
    List<Province> list = <Province>[];
    list = parsedJson.map((i) => Province.fromJson(i)).toList();
    return ProvincesResponse(
      provinces: list,
    );
  }
}
