import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:line_icons/line_icons.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/news/controllers/news_controller.dart';
import 'package:rankdmeesuk/app/modules/news/models/news_detail.dart';
import 'package:rankdmeesuk/app/shared/utils/datetime/datetime_util.dart';
import 'package:rankdmeesuk/app/shared/widgets/text/x_text_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class NewsDetailView extends GetView<NewsController> {
  const NewsDetailView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: ThemeConfig.primaryColor,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
            onPressed: () {
              Get.back();
            },
          ),
          centerTitle: true,
          title: XTextWidget(
            text: 'รายละเอียดข่าวสาร',
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              buildNewsDetail(context),
            ],
          ),
        ));
  }

  Widget buildNewsDetail(BuildContext context) {
    NewsDetail news = Get.arguments['newsDetail'];
    return Container(
        padding: const EdgeInsets.all(10),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(news.newsTitle ?? '',
              maxLines: 2,
              textAlign: TextAlign.left,
              style: TextStyle(fontFamily: ThemeConfig.PROMPT_MEDUIM, fontSize: 14.sp)),
          SizedBox(height: 5),
          Row(
            children: [
              Icon(
                LineIcons.calendar,
                color: Colors.pink,
              ),
              SizedBox(width: 5),
              Text(DateTimeUtil.convertStringDateToThaiFormat(news.newsDateTimeLaunch),
                  style: TextStyle(fontFamily: ThemeConfig.PROMPT_REGULAR, fontSize: 10.sp)),
            ],
          ),
          SizedBox(height: 10),
          Obx(
            () => buildImageSlider(context, news),
          ),
          SizedBox(height: 10),
          Html(
            data: '${news.newContent ?? ''} ',
          ),
          SizedBox(height: 10),
          Text('เอกสารเพิ่มเติม',
              textAlign: TextAlign.left, style: TextStyle(fontFamily: ThemeConfig.PROMPT_BOLD, fontSize: 13.sp)),
          SizedBox(height: 10),
          Container(
            height: 200,
            margin: const EdgeInsets.only(left: 20),
            child: ListView.builder(
                itemCount: news.newsPdf?.length,
                itemBuilder: (context, index) {
                  NewsPdf pdf = news.newsPdf![index];
                  return Container(
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            style: TextStyle(
                                fontFamily: ThemeConfig.PROMPT_REGULAR, fontSize: 14.sp, color: Colors.blueAccent),
                            text: pdf.pdfName,
                            recognizer: TapGestureRecognizer()
                              ..onTap = () async {
                                await _launchInBrowser(pdf.pdfPath!);
                              },
                          ),
                        ],
                      ),
                    ),
                  );
                }),
          ),
        ]));
  }

  Widget buildImageSlider(BuildContext context, NewsDetail news) {
    if (news.newsImages!.isEmpty) {
      return SizedBox();
    }
    return Stack(children: [
      CarouselSlider.builder(
        itemCount: news.newsImages?.length,
        options: CarouselOptions(
          autoPlay: true,
          aspectRatio: 1.9,
          enlargeCenterPage: false,
          viewportFraction: 1,
          onPageChanged: (index, reason) {
            controller.currentSlidIndex(index);
          },
        ),
        itemBuilder: (context, index, realIdx) {
          NewsImage image = news.newsImages![index];
          return GestureDetector(
            onTap: () {},
            child: Container(
              decoration: BoxDecoration(color: Colors.transparent),
              margin: EdgeInsets.zero,
              child: CachedNetworkImage(
                imageUrl: image.imageFile!,
                fit: BoxFit.cover,
                errorWidget: (context, url, error) => Icon(
                  Icons.image,
                  size: 178.h,
                  color: Colors.grey,
                ),
              ),
            ),
          );
        },
      ),
      buildIndicator(news),
    ]);
  }

  Widget buildIndicator(NewsDetail news) {
    return Positioned(
      bottom: 10,
      left: 0,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: news.newsImages!.asMap().entries.map((entry) {
          return GestureDetector(
            // onTap: () => controller.carouselController.animateToPage(entry.key),
            child: Container(
              width: 12.0,
              height: 12.0,
              margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: controller.currentSlidIndex.value == entry.key
                      ? Colors.amberAccent
                      : Colors.white.withOpacity(controller.currentSlidIndex.value == entry.key ? 0.9 : 0.9)),
            ),
          );
        }).toList(),
      ),
    );
  }

  Future<void> _launchInBrowser(String url) async {
    final Uri param = Uri.parse(url);
    if (!await launchUrl(
      param,
      mode: LaunchMode.externalApplication,
    )) {
      throw 'Could not launch $url';
    }
  }
}
