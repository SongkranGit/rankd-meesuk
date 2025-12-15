import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/shared/widgets/clipper/curved_bottom_clipper.dart';

import '../controllers/contact_controller.dart';

class ContactView extends GetView<ContactController> {
  const ContactView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Color(0xFFFFF3C7),
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back_ios, size: 25.w, color: Colors.black45),
        ),
        title: Text('ติดต่อสอบถาม',
            style: TextStyle(fontSize: 18.sp, fontFamily: ThemeConfig.PROMPT_REGULAR, color: Colors.black45)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          buildImageSection(context),
          SizedBox(height: 10),
          buildSuggestionText(),
          SizedBox(height: 10),
          buildChatButton(),
        ],
      ),
    );
  }

  Widget buildImageSection(BuildContext context) {
    return ClipPath(
      clipper: CurvedBottomClipper(),
      child: Container(
        color: Color(0xFFFFF3C7),
        height: MediaQuery.of(context).size.height * 0.40,
        child: Center(
          child: Padding(
            padding: EdgeInsets.only(bottom: 10),
            child: Image.asset('assets/images/chat.png'),
          ),
        ),
      ),
    );
  }

  Widget buildSuggestionText() {
    return Container(
      padding: const EdgeInsets.only(left: 20, right: 20),
      child: Column(
        children: [
          SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'ปรึกษาเจ้าหน้าที่',
              style:
                  TextStyle(fontSize: 16.sp, fontFamily: ThemeConfig.PROMPT_BOLD, color: ThemeConfig.primaryTextColor),
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              '',
              style: TextStyle(
                wordSpacing: 2,
                letterSpacing: 0.8,
                fontSize: 12.sp,
                fontFamily: ThemeConfig.PROMPT_REGULAR,
                color: ThemeConfig.primaryTextColor,
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget buildChatButton() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Container(
        height: 50.h,
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: ThemeConfig.primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30.0),
            ),
          ),
          onPressed: () {
            // Get.to(() => ChatView(), transition: Transition.fadeIn, binding: ChatBinding());
          },
          child: Text(
            'เริ่มการสนทนา',
            style: TextStyle(fontSize: 16.sp, fontFamily: ThemeConfig.PROMPT_REGULAR, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
