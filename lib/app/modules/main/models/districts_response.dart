import 'package:rankdmeesuk/app/modules/main/models/District.dart';

class DistrictsResponse {
  final List<District> districts;

  DistrictsResponse({required this.districts});

  factory DistrictsResponse.fromJson(List<dynamic> parsedJson) {
    List<District> list = <District>[];
    list = parsedJson.map((i) => District.fromJson(i)).toList();
    return DistrictsResponse(
      districts: list,
    );
  }
}
