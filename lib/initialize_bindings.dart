import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/about/controllers/about_controller.dart';
import 'package:rankdmeesuk/app/modules/consent/controllers/consent_controller.dart';
import 'package:rankdmeesuk/app/modules/consent/repositories/information_repository.dart';
import 'package:rankdmeesuk/app/modules/consent/services/information_service.dart';
import 'package:rankdmeesuk/app/modules/knowledge/services/knowledge_service.dart';
import 'package:rankdmeesuk/app/modules/main/services/address_service.dart';
import 'package:rankdmeesuk/app/modules/main/services/menu_service.dart';
import 'package:rankdmeesuk/app/modules/member/services/member_service.dart';
import 'package:rankdmeesuk/app/modules/news/controllers/news_controller.dart';
import 'package:rankdmeesuk/app/modules/news/services/news_service.dart';
import 'package:rankdmeesuk/app/modules/notification/services/notification_service.dart';
import 'package:rankdmeesuk/app/modules/splash/controllers/splash_screen_controller.dart';

import 'app/modules/assessment/controllers/assessment_controller.dart';
import 'app/modules/home/controllers/home_controller.dart';
import 'app/modules/knowledge/controllers/knowledge_controller.dart';
import 'app/modules/login/controllers/login_controller.dart';
import 'app/modules/login/repositories/auth_repository.dart';
import 'app/modules/login/service/login_service.dart';
import 'app/modules/main/controllers/main_controller.dart';
import 'app/modules/member/repositories/member_repository.dart';

class InitializeBindings extends Bindings {
  @override
  void dependencies() {
    // Repository
    Get.lazyPut<IAuthRepository>(() => AuthRepository(), fenix: true);
    Get.lazyPut<IInformationRepository>(() => InformationRepository(), fenix: true);
    Get.lazyPut<IMemberRepository>(() => MemberRepository(), fenix: true);
    // Service
    Get.lazyPut<IInformationService>(() => InformationService(), fenix: true);
    Get.lazyPut<INewsService>(() => NewsService(), fenix: true);
    Get.lazyPut<IMenuService>(() => MenuService(), fenix: true);
    Get.lazyPut<IKnowledgeService>(() => KnowledgeService(), fenix: true);
    Get.lazyPut<INotificationService>(() => NotificationService(), fenix: true);
    Get.lazyPut<ILoginService>(() => LoginService(), fenix: true);
    Get.lazyPut<IMemberService>(() => MemberService(), fenix: true);
    Get.lazyPut<IAddressService>(() => AddressService(), fenix: true);
    // Controller
    Get.lazyPut<MainController>(() => MainController());
    Get.lazyPut<ConsentController>(() => ConsentController());
    Get.lazyPut<SplashScreenController>(() => SplashScreenController());
    Get.lazyPut<LoginController>(() => LoginController(), fenix: true);
    Get.lazyPut<AboutController>(() => AboutController(), fenix: true);
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
    Get.lazyPut<NewsController>(() => NewsController(), fenix: true);
    Get.lazyPut<AssessmentController>(() => AssessmentController(), fenix: true);
    Get.lazyPut<KnowledgeController>(() => KnowledgeController(), fenix: true);
  }
}
