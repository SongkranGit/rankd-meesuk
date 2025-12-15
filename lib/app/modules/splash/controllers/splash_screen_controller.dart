import 'dart:io';

import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/consent/models/information.dart';
import 'package:rankdmeesuk/app/modules/consent/services/information_service.dart';

import '../../login/models/auth.dart';
import '../../login/repositories/auth_repository.dart';

class SplashScreenController extends GetxController {
  final IAuthRepository authRepository = Get.find();
  final IInformationService iInformationService = Get.find();
  RxBool isLoggedIn = false.obs;
  RxBool isAcceptedConsent = false.obs;
  RxBool isVerifiedOtp = false.obs;
  Rxn<Information> information = Rxn<Information>();

  @override
  void onInit() async {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {}

  void checkLoginStatus() {
    Auth? auth = authRepository.getAuth();
    if (auth != null) {
      this.isLoggedIn(auth.isLoggedIn);
      this.isVerifiedOtp(auth.isVerifiedOtp);
      this.isAcceptedConsent(auth.isAcceptedConsent!);
    }
  }
}
