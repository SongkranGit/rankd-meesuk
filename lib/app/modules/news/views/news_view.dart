import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/news/models/news.dart';
import 'package:rankdmeesuk/app/shared/utils/datetime/datetime_util.dart';
import 'package:rankdmeesuk/app/shared/widgets/header/common_header.dart';

import '../controllers/news_controller.dart';

class NewsView extends GetView<NewsController> {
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
            decoration: BoxDecoration(gradient: ThemeConfig.backgroundLinearGradient),
            child: Column(
              children: [
                CommonHeader(
                  onPressQrcode: () {},
                  title: 'ข่าวสาร',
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
            itemCount: controller.newsList.length,
            itemBuilder: (BuildContext context, int index) {
              News news = controller.newsList[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: buildNewsItem(news),
              );
            }));
  }

  Widget buildNewsList() {
    return Expanded(
      child: ListView.builder(
        shrinkWrap: true,
        padding: const EdgeInsets.all(8),
        itemCount: controller.newsList.length,
        itemBuilder: (context, index) {
          final news = controller.newsList[index];
          return buildNewsItem(news);
        },
      ),
    );
  }

  Widget buildNewsItem(News news) {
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
              Text(news.newsTitle ?? '',
                  maxLines: 2,
                  textAlign: TextAlign.left,
                  style: TextStyle(fontFamily: ThemeConfig.PROMPT_MEDUIM, fontSize: 14.sp)),
              SizedBox(height: 5),
              news.newsCoverImage != null
                  ? GestureDetector(
                      onTap: () async {
                        await controller.navigateToNewsDetailScreen(news.newsId!);
                      },
                      child: CachedNetworkImage(imageUrl: news.newsCoverImage!))
                  : SizedBox(),
              SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(DateTimeUtil.convertStringDateToThaiFormat(news.newsDateTimeLaunch),
                      style: TextStyle(
                        fontFamily: ThemeConfig.PROMPT_REGULAR,
                        fontWeight: FontWeight.w600,
                        fontSize: 10.sp,
                      )),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          style: TextStyle(
                            fontFamily: ThemeConfig.PROMPT_REGULAR,
                            fontSize: 12.sp,
                            color: Colors.green,
                            fontWeight: FontWeight.w600,
                          ),
                          text: 'อ่านต่อ ',
                          recognizer: TapGestureRecognizer()
                            ..onTap = () async {
                              await controller.navigateToNewsDetailScreen(news.newsId!);
                            },
                        ),
                        TextSpan(
                            style: TextStyle(
                              fontFamily: ThemeConfig.PROMPT_REGULAR,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.green,
                            ),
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
