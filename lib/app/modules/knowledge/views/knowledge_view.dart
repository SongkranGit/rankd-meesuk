import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/knowledge/models/knowledge.dart';
import 'package:rankdmeesuk/app/shared/utils/datetime/datetime_util.dart';
import 'package:rankdmeesuk/app/shared/widgets/header/common_header.dart';

import '../controllers/knowledge_controller.dart';

class KnowledgeView extends GetView<KnowledgeController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => SmartRefresher(
          onRefresh: (() async {
            await controller.onRefresh();
          }),
          key: controller.refreshKey,
          controller: controller.refreshController,
          header: WaterDropMaterialHeader(
            color: Colors.white,
            backgroundColor: ThemeConfig.primaryButtonColor,
          ),
          child: Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(gradient: ThemeConfig.backgroundLinearGradient),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                CommonHeader(
                  onPressQrcode: () {},
                  title: 'คลังความรู้',
                ),
                buildKnowledgeList(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildKnowledgeList() {
    return Expanded(
        child: ListView.builder(
            shrinkWrap: true,
            padding: const EdgeInsets.all(15),
            itemCount: controller.knowledgeList.length,
            itemBuilder: (BuildContext context, int index) {
              Knowledge knowledge = controller.knowledgeList[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: buildKnowledgeItem(knowledge),
              );
            }));
  }

  Widget buildKnowledgeItem(Knowledge knowledge) {
    return Card(
      elevation: 3,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ThemeConfig.borderRadius),
      ),
      child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(knowledge.knowledgesTitle ?? '',
                  maxLines: 2,
                  textAlign: TextAlign.left,
                  style: TextStyle(fontFamily: ThemeConfig.PROMPT_MEDUIM, fontSize: 14.sp)),
              SizedBox(height: 5),
              knowledge.knowledgesCoverImage != null
                  ? GestureDetector(
                      onTap: () async {
                        await controller.navigateToKnowledgeDetailScreen(knowledge.knowledgesId!);
                      },
                      child: CachedNetworkImage(
                        imageUrl: knowledge.knowledgesCoverImage ?? '',
                        height: 100.h,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ))
                  : SizedBox(),
              SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    DateTimeUtil.convertStringDateToThaiFormat(knowledge.knowledgesDateTimeLaunch),
                    style: TextStyle(
                      fontFamily: ThemeConfig.PROMPT_REGULAR,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          style: TextStyle(
                              fontFamily: ThemeConfig.PROMPT_REGULAR,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.green),
                          text: 'อ่านต่อ ',
                          recognizer: TapGestureRecognizer()
                            ..onTap = () async {
                              await controller.navigateToKnowledgeDetailScreen(knowledge.knowledgesId!);
                            },
                        ),
                        TextSpan(
                            style:
                                TextStyle(fontFamily: ThemeConfig.PROMPT_REGULAR, fontSize: 12.sp, color: Colors.green),
                            text: '>>')
                      ],
                    ),
                  )
                ],
              )
            ],
          )),
    );
  }
}
