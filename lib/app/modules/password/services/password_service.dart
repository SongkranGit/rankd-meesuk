import 'package:dio/dio.dart';
import 'package:rankdmeesuk/app/middleware/api/api_client.dart';
import 'package:rankdmeesuk/app/middleware/api/api_endpoints.dart';
import 'package:rankdmeesuk/app/middleware/api/api_response.dart';
import 'package:rankdmeesuk/app/modules/password/models/Change_password_request.dart';
import 'package:rankdmeesuk/app/modules/password/models/Password_request.dart';

import '../models/forgot_password_response.dart';

abstract class IPasswordService {
  Future<ApiResponse> changePassword(PasswordRequest request);
  Future<ApiResponse> resetPassword(ChangePasswordRequest request);
  Future<ForgotPasswordResponse> forgotPassword(String memberIdCard);
}

class PasswordService implements IPasswordService {
  @override
  Future<ApiResponse> changePassword(PasswordRequest request) async {
    FormData formData = FormData.fromMap({
      "member_idcard": request.memberIdcard,
      "member_password_o": request.memberPasswordO,
      "member_password_n": request.memberPasswordN,
      "member_password_c": request.memberPasswordC,
    });
    Response response = await ApiClient().putFormData(ApiEndpoints.CHANGE_PASSWORD, formData);
    return ApiResponse.fromJson(response);
  }

  @override
  Future<ForgotPasswordResponse> forgotPassword(String memberIdCard) async {
    FormData formData = FormData.fromMap({
      "member_idcard": memberIdCard,
    });
    Response response = await ApiClient().putFormData(ApiEndpoints.FORGOT_PASSWORD, formData);
    return ForgotPasswordResponse.fromJson(response.data);
  }

  @override
  Future<ApiResponse> resetPassword(ChangePasswordRequest request) async {
    FormData formData = FormData.fromMap({
      "member_id": request.memberId,
      "member_password_n": request.memberPasswordN,
      "token": request.token,
      "pin_code": request.pinCode,
    });
    Response response = await ApiClient().putFormData(ApiEndpoints.RESET_PASSWORD, formData);
    return ApiResponse.fromJson(response);
  }
}
