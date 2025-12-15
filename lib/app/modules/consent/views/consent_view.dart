import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:getwidget/components/checkbox/gf_checkbox.dart';
import 'package:getwidget/size/gf_size.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/shared/widgets/button/x_button.dart';
import 'package:rankdmeesuk/app/shared/widgets/text/x_text_widget.dart';
import 'package:rankdmeesuk/gen/assets.gen.dart';

import '../controllers/consent_controller.dart';

class ConsentView extends GetView<ConsentController> {
  const ConsentView({Key? key}) : super(key: key);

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
      body: Obx(
        () => Container(
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(gradient: ThemeConfig.backgroundLinearGradient),
          child: Column(
            children: [
              buildHeader(),
              XTextWidget(
                text: 'นโยบายคุ้มครองข้อมูล ส่วนบุคคล',
                color: Colors.white,
                fontSize: 20,
                textAlign: TextAlign.center,
              ),
              Expanded(
                child: buildBody(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildHeader() {
    return Padding(
      padding: EdgeInsets.only(top: 60.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            Assets.images.rankdLogo.path,
          ),
          SizedBox(width: 10),
          Image.asset(
            Assets.images.rankdLogo2.path,
          ),
        ],
      ),
    );
  }

  Widget buildBody(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(20)),
        color: Colors.white,
      ),
      child: Container(
        margin: EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(15)),
          color: Color(0xFFF1F3F9),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Html(
                    data: '${controller.information.value?.infoConsent ?? ''} ',
                  ),
                ),
              ),
              Container(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        GFCheckbox(
                          size: GFSize.SMALL,
                          activeBgColor: ThemeConfig.primaryButtonColor,
                          onChanged: (value) {
                            controller.isAcceptedConsent(value);
                          },
                          value: controller.isAcceptedConsent.value,
                        ),
                        Text(
                          'ฉันยอมรับข้อกำหนดและเงื่อนไข',
                          style: TextStyle(fontFamily: ThemeConfig.PROMPT_REGULAR, fontSize: 14.sp),
                        )
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 5),
                      child: XButton(
                        btnName: 'ยืนยัน',
                        fontSize: 16,
                        padding: 5,
                        // minWidth: double.infinity,
                        radius: 10,
                        backgroundColor:
                            controller.isAcceptedConsent.value ? ThemeConfig.primaryButtonColor : Colors.grey[400],
                        onPressed: () async {
                          if (controller.isAcceptedConsent.value) {
                            await controller.navigateToRegisterScreen();
                          }
                        },
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
