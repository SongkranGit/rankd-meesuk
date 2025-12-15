import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/assessment_history/services/assessment_history_service.dart';

import '../controllers/assessment_history_controller.dart';

class AssessmentHistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IAssessmentHistoryService>(() => AssessmentHistoryService());
    Get.lazyPut<AssessmentHistoryController>(() => AssessmentHistoryController());
  }
}
