import 'package:rankdmeesuk/app/modules/main/models/menu.dart';

class MenuResponse {
  final List<Menu> menus;

  MenuResponse({required this.menus});

  factory MenuResponse.fromJson(List<dynamic> parsedJson) {
    List<Menu> list = <Menu>[];
    list = parsedJson.map((i) => Menu.fromJson(i)).toList();
    return MenuResponse(
      menus: list,
    );
  }
}
