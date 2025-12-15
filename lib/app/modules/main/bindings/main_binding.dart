import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/assessment/controllers/assessment_controller.dart';
import 'package:rankdmeesuk/app/modules/home/controllers/home_controller.dart';
import 'package:rankdmeesuk/app/modules/knowledge/controllers/knowledge_controller.dart';
import 'package:rankdmeesuk/app/modules/member/repositories/member_repository.dart';
import 'package:rankdmeesuk/app/modules/member/services/member_service.dart';
import 'package:rankdmeesuk/app/modules/news/controllers/news_controller.dart';

import '../controllers/main_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainController>(() => MainController());
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<NewsController>(() => NewsController());
    Get.lazyPut<AssessmentController>(() => AssessmentController());
    Get.lazyPut<KnowledgeController>(() => KnowledgeController());
    Get.lazyPut<IMemberService>(() => MemberService());
    Get.lazyPut<IMemberRepository>(() => MemberRepository());
  }
}
