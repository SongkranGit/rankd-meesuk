import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/consent/repositories/information_repository.dart';
import 'package:rankdmeesuk/app/modules/login/bindings/login_binding.dart';
import 'package:rankdmeesuk/app/modules/login/models/auth.dart';
import 'package:rankdmeesuk/app/modules/login/repositories/auth_repository.dart';
import 'package:rankdmeesuk/app/modules/login/views/login_view.dart';
import 'package:rankdmeesuk/app/modules/main/models/menu.dart';
import 'package:rankdmeesuk/app/modules/main/services/menu_service.dart';
import 'package:rankdmeesuk/app/modules/member/models/member.dart';
import 'package:rankdmeesuk/app/modules/member/repositories/member_repository.dart';
import 'package:rankdmeesuk/app/modules/member/services/member_service.dart';

class MainController extends GetxController with GetSingleTickerProviderStateMixin {
  final IAuthRepository authRepository = Get.find();
  final IInformationRepository informationRepository = Get.find();
  final IMemberRepository memberRepository = Get.find();
  final IMemberService memberService = Get.find();
  final IMenuService menuService = Get.find();
  final zoomDrawerController = ZoomDrawerController();
  late TabController tabController;
  GlobalKey<CurvedNavigationBarState> bottomNavigationKey = GlobalKey();
  RxBool isLoading = false.obs;
  RxInt currentTabIndex = 2.obs; // default tab index
  RxList<Menu> mainMenus = <Menu>[].obs;
  RxList<Menu> sideBarMenus = <Menu>[].obs;
  RxList<Menu> bottomTabMenus = <Menu>[].obs;
  RxString profileImageUrl = ''.obs;
  RxString memberFullName = ''.obs;
  Rxn<Member> member = Rxn<Member>();
  RxString selectedBottomMenu = 'HOME'.obs;
  RxInt previousTabIndex = 0.obs;

  @override
  void onInit() async {
    super.onInit();
    setupTabBar();
    await Future.wait<void>([
      (() async => await fetchMemberProfile())(),
      (() async => await fetchMenu())(),
    ]);
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }

  setupTabBar() {
    tabController = TabController(length: 5, vsync: this);
    tabController.index = currentTabIndex.value;
    tabController.addListener(() async {
      previousTabIndex(currentTabIndex.value);
    });
  }

  Future<void> logout(BuildContext context) async {
    AwesomeDialog(
      context: context,
      padding: EdgeInsets.only(top: 20.w),
      headerAnimationLoop: false,
      dialogType: DialogType.noHeader,
      desc: 'คุณยืนยันการออกจากระบบหรือไม่',
      buttonsTextStyle: TextStyle(fontSize: 13.sp, fontFamily: ThemeConfig.PROMPT_REGULAR),
      btnOkOnPress: () async {
        await clearUserInformation();
        Get.off(() => LoginView(), binding: LoginBinding());
      },
      btnOkColor: ThemeConfig.primaryColor,
      btnOkText: 'ออกจากระบบ',
      btnCancelOnPress: () {},
      btnCancelColor: Color(0xFFAAAAAA),
      btnCancelText: 'ยกเลิก',
    ).show();
  }

  Future<void> clearUserInformation() async {
    Auth? auth = authRepository.getAuth();
    if (auth != null) {
      auth.isLoggedIn = false;
      auth.token = '';
      await authRepository.save(auth);
    }
    await memberRepository.delete();
  }

  Future<void> fetchMenu() async {
    try {
      isLoading(true);
      await menuService.fetchMainMenu().then((response) {
        if (response.menus.isNotEmpty) {
          if (response.menus.isNotEmpty) {
            setBottomTabMenu(response.menus);
            setHomeMenu(response.menus);
          }
        }
      });

      await menuService.fetchSidebarMenu().then((response) {
        if (response.menus.isNotEmpty) {
          setSidebarMenu(response.menus);
        }
      });
    } finally {
      isLoading(false);
    }
  }

  void setBottomTabMenu(List<Menu> menus) {
    var bottomTabMenus = menus.where((menu) => menu.position == 'bottom').toList();
    this.bottomTabMenus.value = bottomTabMenus;
  }

  void setHomeMenu(List<Menu> menus) {
    var homeMenu = menus.where((menu) => menu.position == 'main').toList();
    this.mainMenus.value = homeMenu;
  }

  void setSidebarMenu(List<Menu> menus) {
    this.sideBarMenus.value = menus;
  }

  fetchMemberProfile() async {
    Member? currentMember = memberRepository.getMember();
    if (currentMember != null && currentMember.memberIdcard != null) {
      Member? profile = await memberService.getMemberProfile(currentMember!.memberIdcard!);
      if (profile != null) {
        member(profile);
        memberFullName.value = '${member.value?.memberFirstname ?? ''} ${member.value?.memberLastname ?? ''}';
      }
    }
  }

  updateMemberProfile(String imageUrl) {
    profileImageUrl(imageUrl);
  }

  setSelectedBottomMenu(Menu menu) {
    if (menu.type != 'WEBVIEW') {
      selectedBottomMenu.value = menu.type ?? '';
    }

    if (menu.type == 'HOME') {
      navigateTo(2);
    } else if (menu.type == 'NEWS') {
      navigateTo(0);
    } else if (menu.type == 'KNOWLEDGE') {
      navigateTo(1);
    } else if (menu.type == 'WEBVIEW' && menu.name == 'แบบประเมิน') {
      navigateTo(3);
    }
  }

  void navigateTo(int index) {
    tabController.animateTo(index);
    currentTabIndex.value = index;
    bottomNavigationKey.currentState?.setPage(index); // ✅ Trigger navigation programmatically
  }
}
