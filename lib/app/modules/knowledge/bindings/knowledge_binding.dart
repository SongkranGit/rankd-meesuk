import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/knowledge/services/knowledge_service.dart';

import '../controllers/knowledge_controller.dart';

class KnowledgeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<KnowledgeController>(
      () => KnowledgeController(),
    );

    Get.lazyPut<IKnowledgeService>(
      () => KnowledgeService(),
    );
  }
}
