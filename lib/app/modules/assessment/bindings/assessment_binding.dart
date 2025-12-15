import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/assessment/services/assessment_service.dart';

import '../controllers/assessment_controller.dart';

class AssessmentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AssessmentController>(() => AssessmentController());
    Get.put<IAssessmentService>(AssessmentService());
  }
}
