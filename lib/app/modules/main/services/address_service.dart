import 'package:dio/dio.dart';
import 'package:rankdmeesuk/app/middleware/api/api_client.dart';
import 'package:rankdmeesuk/app/middleware/api/api_endpoints.dart';
import 'package:rankdmeesuk/app/modules/main/models/District.dart';
import 'package:rankdmeesuk/app/modules/main/models/Province.dart';
import 'package:rankdmeesuk/app/modules/main/models/amphur.dart';
import 'package:rankdmeesuk/app/modules/main/models/amphurs_response.dart';
import 'package:rankdmeesuk/app/modules/main/models/districts_response.dart';
import 'package:rankdmeesuk/app/modules/main/models/provinces_response.dart';

abstract class IAddressService {
  Future<ProvincesResponse> getProvinces();

  Future<AmphursResponse> getAmphur(String provinceId);

  Future<DistrictsResponse> getDistrict(String amphurId);
}

class AddressService implements IAddressService {
  @override
  Future<AmphursResponse> getAmphur(String provinceId) async {
    Response response = await ApiClient().get(ApiEndpoints.AMPHUR.replaceAll("{provinceId}", provinceId));
    return AmphursResponse.fromJson(response.data);
  }

  @override
  Future<DistrictsResponse> getDistrict(String amphurId) async {
    Response response = await ApiClient().get(ApiEndpoints.DISTRICT.replaceAll("{amphurId}", amphurId));
    return DistrictsResponse.fromJson(response.data);
  }

  @override
  Future<ProvincesResponse> getProvinces() async {
    Response response = await ApiClient().get(ApiEndpoints.PROVINCE);
    return ProvincesResponse.fromJson(response.data);
  }
}
