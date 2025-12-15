import 'package:rankdmeesuk/app/modules/main/models/amphur.dart';

class AmphursResponse {
  final List<Amphur> amphurs;

  AmphursResponse({required this.amphurs});

  factory AmphursResponse.fromJson(List<dynamic> parsedJson) {
    List<Amphur> list = <Amphur>[];
    list = parsedJson.map((i) => Amphur.fromJson(i)).toList();
    return AmphursResponse(
      amphurs: list,
    );
  }
}
