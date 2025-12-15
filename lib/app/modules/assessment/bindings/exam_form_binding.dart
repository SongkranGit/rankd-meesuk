import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/assessment/controllers/exam_form_controller.dart';

class ExamFormBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ExamFormController>(() => ExamFormController());
  }
}
