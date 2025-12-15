import 'package:dio/dio.dart';
import 'package:rankdmeesuk/app/middleware/api/api_client.dart';
import 'package:rankdmeesuk/app/middleware/api/api_endpoints.dart';
import 'package:rankdmeesuk/app/modules/consent/models/information.dart';

abstract class IInformationService {
  Future<Information> getInformation();
}

class InformationService implements IInformationService {
  @override
  Future<Information> getInformation() async {
    Response response = await ApiClient().get(ApiEndpoints.INFORMATION);
    return Information.fromJson(response);
  }
}
