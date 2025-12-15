import 'package:dio/dio.dart';
import 'package:rankdmeesuk/app/middleware/api/api_client.dart';
import 'package:rankdmeesuk/app/middleware/api/api_endpoints.dart';
import 'package:rankdmeesuk/app/modules/main/models/menu_response.dart';

abstract class IMenuService {
  Future<MenuResponse> fetchMainMenu();
  Future<MenuResponse> fetchSidebarMenu();
}

class MenuService implements IMenuService {
  @override
  Future<MenuResponse> fetchMainMenu() async {
    Response response = await ApiClient().get(ApiEndpoints.MENU_MAIN);
    return MenuResponse.fromJson(response.data);
  }

  @override
  Future<MenuResponse> fetchSidebarMenu() async {
    Response response = await ApiClient().get(ApiEndpoints.MENU_SIDE_BAR);
    return MenuResponse.fromJson(response.data);
  }
}
