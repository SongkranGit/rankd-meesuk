import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/member/models/member.dart';
import 'package:rankdmeesuk/app/modules/member/repositories/member_repository.dart';
import 'package:rankdmeesuk/app/modules/qrcode/bindings/qrcode_binding.dart';
import 'package:rankdmeesuk/app/modules/qrcode/views/qrcode_webview_view.dart';

class QrcodeController extends GetxController with GetSingleTickerProviderStateMixin {
  final IMemberRepository memberRepository = Get.find();
  late final TabController tabController;
  final GlobalKey globalKey = GlobalKey();
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  RxString qrcodePattern = ''.obs;
  late List<Tab> qrcodeTabs = [];
  RxBool scanning = false.obs;

  @override
  void onInit() {
    super.onInit();
    initTabs();
    tabController = TabController(vsync: this, length: qrcodeTabs.length);
    tabController.index = 0;
    tabController.addListener(() async {
      if (tabController.index == 0) {}
    });
    Member? member = memberRepository.getMember();
    if (member != null) {
      qrcodePattern(member.profileWebview);
    }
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

  void initTabs() {
    qrcodeTabs = <Tab>[
      Tab(child: Text('แสกนคิวอาร์โค๊ด', style: TextStyle(fontFamily: ThemeConfig.PROMPT_REGULAR, fontSize: 14.sp))),
      Tab(child: Text('คิวอาร์โค้ดของฉัน', style: TextStyle(fontFamily: ThemeConfig.PROMPT_REGULAR, fontSize: 14.sp))),
    ];
  }

  // void setQRViewController(QRViewController? controller) {
  //   qrViewController = controller;
  //   update();
  // }

  void showQrcodeWebView(String? qrcodeUrl) {
    bool validURL = Uri.parse(qrcodeUrl!).isAbsolute;
    if (validURL) {
      Get.to(() => QrcodeWebviewView(), arguments: {"qrcode_url": qrcodeUrl}, binding: QrcodeBinding())?.then((value) {
        //  qrViewController?.resumeCamera();
      });
    }
  }
}
