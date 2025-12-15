import 'package:dio/dio.dart';
import 'package:rankdmeesuk/app/middleware/api/api_client.dart';
import 'package:rankdmeesuk/app/middleware/api/api_endpoints.dart';
import 'package:rankdmeesuk/app/middleware/api/api_response.dart';
import 'package:rankdmeesuk/app/modules/member/models/Member_signup_response.dart';
import 'package:rankdmeesuk/app/modules/member/models/Verity_otp.dart';
import 'package:rankdmeesuk/app/modules/member/models/jobs_response.dart';
import 'package:rankdmeesuk/app/modules/member/models/member.dart';
import 'package:rankdmeesuk/app/modules/register/models/member_register_request.dart';

abstract class IMemberService {
  Future<MemberSignupResponse> signup(MemberRegisterRequest request);

  Future<ApiResponse> verifyOTP(VerityOtp verityOtp);

  Future<Member?> getMemberProfile(String idCard);

  Future<ApiResponse> changePassword(String oldPassword, String newPassword, String confirmPassword);

  Future<ApiResponse> resetPassword(String memberId, String newPassword);

  Future<JobsResponse> getJobs();
}

class MemberService extends IMemberService {
  @override
  Future<Member?> getMemberProfile(String idCard) async {
    Response response = await ApiClient().get(ApiEndpoints.MEMBER_PROFILE.replaceAll("{id_card}", idCard));
    return Member.fromJson(response.data);
  }

  @override
  Future<ApiResponse> changePassword(String oldPassword, String newPassword, String confirmPassword) async {
    Map<String, dynamic> request = {
      'member_idcard': 0,
      'member_password_o': oldPassword,
      'member_password_n': newPassword,
      'member_password_c': confirmPassword,
    };
    Response response = await ApiClient().put(ApiEndpoints.CHANGE_PASSWORD, data: request);
    return ApiResponse.fromJson(response.data);
  }

  @override
  Future<ApiResponse> resetPassword(String memberId, String newPassword) async {
    Map<String, dynamic> request = {'memberId': memberId, 'member_password_o': newPassword};
    Response response = await ApiClient().get(ApiEndpoints.RESET_PASSWORD, data: request);
    return ApiResponse.fromJson(response.data);
  }

  @override
  Future<JobsResponse> getJobs() async {
    Response response = await ApiClient().get(ApiEndpoints.CAREER);
    return JobsResponse.fromJson(response.data);
  }

  @override
  Future<MemberSignupResponse> signup(MemberRegisterRequest request) async {
    FormData formData = FormData.fromMap(
      {
        "member_firstname": request.memberFirstname,
        "member_lastname": request.memberLastname,
        "member_idcard": request.memberIdcard,
        "member_tel": request.memberTel,
        "member_career_id": request.memberCareerId,
        "member_password": request.memberPassword
      },
    );
    Response response = await ApiClient().postFormData(ApiEndpoints.SIGNUP, formData);
    return MemberSignupResponse.fromJson(response);
  }

  @override
  Future<ApiResponse> verifyOTP(VerityOtp verityOtp) async {
    FormData formData = FormData.fromMap(
      {"member_id": verityOtp.memberId, "token": verityOtp.token, "pin_code": verityOtp.pinCode},
    );
    Response response = await ApiClient().postFormData(ApiEndpoints.VERIFY_OTP, formData);
    return ApiResponse.fromJson(response);
  }
}
