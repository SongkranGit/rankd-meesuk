import 'package:dio/dio.dart';
import 'package:rankdmeesuk/app/middleware/api/api_client.dart';
import 'package:rankdmeesuk/app/middleware/api/api_endpoints.dart';
import 'package:rankdmeesuk/app/modules/login/models/login_response.dart';

abstract class ILoginService {
  Future<LoginResponse> login(String idCard, String password);
}

class LoginService implements ILoginService {
  @override
  Future<LoginResponse> login(String idCard, String password) async {
    FormData formData = FormData.fromMap({"member_idcard": idCard, "member_password": password});
    Response response = await ApiClient().postFormData(ApiEndpoints.AUTH_LOGIN, formData);
    if (response.data != null && response.data["user_type"] != null && response.data["user_type"] != "") {
      var res = LoginResponse.fromJson(response.data);
      res.statusCode = response.statusCode;
      res.status = true;
      return res;
    } else {
      var res = LoginResponse(
          userType: '',
          staffId: '',
          staffUsername: '',
          token: '',
          memberId: '',
          memberIdcard: '',
          memberFirstname: '',
          memberLastname: '',
          memberCareerId: '',
          examPercent: 0);
      res.statusCode = response.statusCode;
      res.status = false;
      res.message = response.data['message'];
      return res;
    }
  }
}
