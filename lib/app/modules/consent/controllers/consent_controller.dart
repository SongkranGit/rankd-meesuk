import 'dart:io';

import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/consent/models/information.dart';
import 'package:rankdmeesuk/app/modules/consent/repositories/information_repository.dart';
import 'package:rankdmeesuk/app/modules/consent/services/information_service.dart';
import 'package:rankdmeesuk/app/modules/login/repositories/auth_repository.dart';
import 'package:rankdmeesuk/app/modules/register/bindings/register_binding.dart';
import 'package:rankdmeesuk/app/modules/register/views/register_view.dart';

import '../../login/models/auth.dart';

class ConsentController extends GetxController {
  final IAuthRepository authRepository = Get.find();
  final IInformationService iInformationService = Get.find();
  final IInformationRepository informationRepository = Get.find();
  RxBool isAcceptedConsent = false.obs;
  Rxn<Information> information = Rxn<Information>();

  @override
  void onInit() async {
    super.onInit();
    await fetchInformation();
    await informationRepository.save(information.value!);
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> fetchInformation() async {
    await iInformationService.getInformation().then((value) {
      if (value.statusCode == HttpStatus.ok) {
        information(value);
      }
    });
  }

  Future<void> navigateToRegisterScreen() async {
    Auth? auth = authRepository.getAuth();
    if (auth == null) {
      auth = Auth(isAcceptedConsent: true, isLoggedIn: false, isVerifiedOtp: false);
    } else {
      auth.isAcceptedConsent = true;
    }
    authRepository.save(auth);
    Get.to(
      () => RegisterView(),
      binding: RegisterBinding(),
      transition: Transition.leftToRight,
    );
  }
}
