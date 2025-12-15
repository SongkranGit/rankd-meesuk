import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';

class QrcodeWebviewView extends GetView {
  const QrcodeWebviewView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String qrCodeUrl = Get.arguments['qrcode_url'];
    return Scaffold(
      appBar: AppBar(
        elevation: 1,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back_ios, size: 25.w, color: Colors.white),
        ),
        title: Text('ข้อมูล QR Code',
            style: TextStyle(fontSize: 18.sp, fontFamily: ThemeConfig.PROMPT_REGULAR, color: Colors.white)),
        centerTitle: true,
      ),
      // body: Center(
      //     child: WebView(
      //   javascriptMode: JavascriptMode.unrestricted,
      //   initialUrl: qrCodeUrl,
      //   onProgress: (int progress) {
      //     print('WebView is loading (progress : $progress%)');
      //   },
      // )),
    );
  }
}
