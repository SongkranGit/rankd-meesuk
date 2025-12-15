import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:rankdmeesuk/app/modules/main/controllers/main_controller.dart';
import 'package:rankdmeesuk/app/modules/main/models/menu.dart';
import 'package:rankdmeesuk/app/modules/member/models/member.dart';
import 'package:rankdmeesuk/app/modules/member/repositories/member_repository.dart';
import 'package:rankdmeesuk/app/modules/member/services/member_service.dart';

class HomeController extends GetxController {
  final MainController mainController = Get.find();
  final IMemberService memberService = Get.find();
  final IMemberRepository memberRepository = Get.find();
  RxBool isLoading = false.obs;
  RxList<Menu> mainMenus = <Menu>[].obs;
  final RefreshController refreshController = RefreshController(initialRefresh: false);
  GlobalKey<FormState> refreshKey = GlobalKey();
  Rxn<Member> member = Rxn<Member>();

  @override
  void onInit() async {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    mainMenus(mainController.mainMenus);
    member = mainController.member;
  }

  @override
  void onClose() {}

  fetchMember() async {
    Member? currentMember = memberRepository.getMember();
    if (currentMember != null && currentMember.memberIdcard != null) {
      Member? memberResponse = await memberService.getMemberProfile(currentMember!.memberIdcard!);
      if (member != null) {
        member(memberResponse);
      }
    }
  }

  onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    await fetchMember();
    refreshController.refreshCompleted();
  }
}
