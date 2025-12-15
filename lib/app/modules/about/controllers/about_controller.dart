import 'dart:io';

import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/consent/models/information.dart';
import 'package:rankdmeesuk/app/modules/consent/services/information_service.dart';

class AboutController extends GetxController {
  final IInformationService iInformationService = Get.find();
  Rxn<Information> information = Rxn<Information>();
  @override
  void onInit() async {
    super.onInit();
    await fetchInformation();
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
}
