import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/consent/bindings/consent_binding.dart';
import 'package:rankdmeesuk/app/modules/consent/views/consent_view.dart';
import 'package:rankdmeesuk/app/modules/register/bindings/register_officer_binding.dart';
import 'package:rankdmeesuk/app/modules/register/views/register_officer_view.dart';
import 'package:rankdmeesuk/app/shared/widgets/text/x_text_widget.dart';
import 'package:rankdmeesuk/gen/assets.gen.dart';

class RegisterMenuView extends GetView {
  const RegisterMenuView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
          backgroundColor: Colors.transparent,
          leading: GestureDetector(
            onTap: () => Get.back(),
            child: Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
            ),
          )),
      body: Container(
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(gradient: ThemeConfig.backgroundLinearGradient),
        child: buildBody(context),
      ),
    );
  }

  Widget buildBody(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.only(top: 60.h),
          height: 100,
          child: Image.asset(Assets.images.rankdLogoLarge.path),
        ),
        Container(
          height: 45,
          child: Image.asset(Assets.images.rankdLogoLargeText.path),
        ),
        SizedBox(height: 20),
        XTextWidget(
          text: 'ลงทะเบียนใช้งาน',
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        Container(
          margin: EdgeInsets.all(15),
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Colors.white,
          ),
          child: Column(
            children: [
              InkWell(
                onTap: () {
                  Get.to(
                    () => ConsentView(),
                    binding: ConsentBinding(),
                    transition: Transition.rightToLeft,
                  );
                },
                child: Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Color(0xFFA4AAF4),
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        Assets.icons.iconPeople,
                        height: 50,
                        width: 50,
                      ),
                      SizedBox(width: 10),
                      XTextWidget(
                        text: 'สำหรับประชาชนทั่วไป',
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              InkWell(
                onTap: () {
                  Get.to(
                    () => RegisterOfficerView(),
                    binding: RegisterOfficerBinding(),
                    transition: Transition.rightToLeft,
                  );
                },
                child: Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: ThemeConfig.primaryButtonColor,
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        Assets.icons.iconOfficer,
                        height: 50,
                        width: 50,
                      ),
                      SizedBox(width: 10),
                      XTextWidget(
                        text: 'สำหรับเจ้าหน้าที่',
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
