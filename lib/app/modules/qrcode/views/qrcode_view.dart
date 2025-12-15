import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/qrcode/views/my_qrcode_view.dart';
import 'package:rankdmeesuk/app/modules/qrcode/views/qrcode_scanner_view.dart';

import '../controllers/qrcode_controller.dart';

class QrcodeView extends GetView<QrcodeController> {
  const QrcodeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 1,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back_ios, size: 25.w, color: Colors.white),
        ),
        title: Text('คิวอาร์โค้ด',
            style: TextStyle(fontSize: 16.sp, fontFamily: ThemeConfig.PROMPT_REGULAR, color: Colors.white)),
        centerTitle: true,
        bottom: buildTabBar(),
      ),
      body: TabBarView(controller: controller.tabController, children: [
        QRCodeScannerView(),
        MyQrcodeView(),
      ]),
    );
  }

  PreferredSizeWidget buildTabBar() {
    return TabBar(
      controller: controller.tabController,
      labelColor: Colors.yellow,
      // labelPadding: EdgeInsets.all(5),
      unselectedLabelColor: Colors.white,
      labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
      unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal, fontSize: 14),
      indicator: ShapeDecoration(shape: RoundedRectangleBorder(), color: Color(0xFF006667)),
      indicatorWeight: 1,
      indicatorColor: Colors.red,
      physics: NeverScrollableScrollPhysics(),
      onTap: (int index) {
        print('Tab $index is tapped');
      },
      enableFeedback: true,
      tabs: controller.qrcodeTabs,
    );
  }
}
