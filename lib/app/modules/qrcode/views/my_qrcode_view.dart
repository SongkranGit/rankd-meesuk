import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/qrcode/controllers/qrcode_controller.dart';

class MyQrcodeView extends GetView<QrcodeController> {
  const MyQrcodeView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 300.h,
        width: 300.w,
        child: RepaintBoundary(
          key: controller.globalKey,
          child: Container(
            decoration: BoxDecoration(color: Colors.white),
            // child: QrImage(
            //   data: controller.qrcodePattern.value,
            //   version: QrVersions.auto,
            //   // embeddedImage: AssetImage('assets/images/icon_app.png'),
            //   embeddedImageStyle: QrEmbeddedImageStyle(
            //     size: Size(45, 45),
            //   ),
            //   size: 270,
            //   gapless: false,
            // ),
          ),
        ),
      ),
    );
  }
}
