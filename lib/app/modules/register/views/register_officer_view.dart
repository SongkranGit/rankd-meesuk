import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/register/controllers/register_officer_controller.dart';
import 'package:rankdmeesuk/gen/assets.gen.dart' show Assets;
import 'package:webview_flutter/webview_flutter.dart';

class RegisterOfficerView extends GetView<RegisterOfficerController> {
  const RegisterOfficerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          onPressed: () {
            Get.back();
          },
        ),
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              Assets.images.rankdLogo.path,
              width: 100,
              height: 80,
            ),
            Image.asset(
              Assets.images.rankdLogoLargeText.path,
              width: 50,
              height: 50,
            ),
          ],
        ),
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(gradient: ThemeConfig.backgroundLinearGradient),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(child: buildBody(context)),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildBody(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(10, 10, 10, 10),
      child: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(ThemeConfig.borderRadius),
          child: WebViewWidget(
            controller: controller.webViewController,
          ),
        ),
      ),
    );
  }
}
