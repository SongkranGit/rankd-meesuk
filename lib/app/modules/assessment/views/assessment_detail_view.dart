import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/assessment/bindings/exam_form_binding.dart';
import 'package:rankdmeesuk/app/modules/assessment/models/exam_detail.dart';
import 'package:rankdmeesuk/app/modules/assessment/views/exam_form_view.dart';
import 'package:rankdmeesuk/app/shared/widgets/clipper/curved_bottom_clipper.dart';

class AssessmentDetailView extends GetView {
  const AssessmentDetailView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ExamDetail? examDetail = Get.arguments['examDetail'];
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Color(0xFFFFF3C7),
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back_ios, size: 25.w, color: Colors.black45),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          buildImageSection(context, examDetail),
          SizedBox(height: 10),
          Expanded(
            child: buildSuggestionText(examDetail),
          ),
          buildButton(),
        ],
      ),
    );
  }

  Widget buildImageSection(BuildContext context, ExamDetail? examDetail) {
    return ClipPath(
      clipper: CurvedBottomClipper(),
      child: Container(
        color: Color(0xFFFFF3C7),
        height: MediaQuery.of(context).size.height * 0.40,
        child: Center(
          child: Padding(
            padding: EdgeInsets.only(bottom: 10),
            child: CachedNetworkImage(
              imageUrl: examDetail?.examImages ?? '',
              fit: BoxFit.cover,
              errorWidget: (context, url, error) => Icon(
                Icons.image,
                size: 178.h,
                color: Colors.grey,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildSuggestionText(ExamDetail? examDetail) {
    return Container(
      padding: const EdgeInsets.only(left: 20, right: 20),
      child: Column(
        children: [
          SizedBox(height: 10),
          Align(
            alignment: Alignment.center,
            child: Text(
              examDetail?.examName ?? '',
              style: TextStyle(
                  fontSize: 16.sp, fontFamily: ThemeConfig.PROMPT_REGULAR, color: ThemeConfig.primaryTextColor),
            ),
          ),
          SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              examDetail?.examDescription ?? '',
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

  Widget buildButton() {
    ExamDetail? examDetail = Get.arguments['examDetail'];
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
            Get.to(
              () => ExamFormView(),
              binding: ExamFormBinding(),
              arguments: {"exam_url": examDetail?.examUrl},
              transition: Transition.fadeIn,
            );
          },
          child: Text(
            'เริ่มทำแบบประเมิน',
            style: TextStyle(fontSize: 18.sp, fontFamily: ThemeConfig.PROMPT_BOLD, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
