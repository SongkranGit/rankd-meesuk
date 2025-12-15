import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/knowledge/controllers/knowledge_controller.dart';
import 'package:rankdmeesuk/app/modules/knowledge/models/knowledge.dart';
import 'package:rankdmeesuk/app/shared/utils/datetime/datetime_util.dart';
import 'package:rankdmeesuk/app/shared/widgets/text/x_text_widget.dart';

class KnowledgeDetailView extends GetView<KnowledgeController> {
  const KnowledgeDetailView({Key? key}) : super(key: key);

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
          text: 'รายละเอียดคลังความรู้',
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        //  decoration: BoxDecoration(gradient: ThemeConfig.backgroundLinearGradient),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(
                child: buildBody(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildBody(BuildContext context) {
    Knowledge knowledge = Get.arguments['knowledge'];
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(knowledge.knowledgesTitle ?? '',
                maxLines: 2,
                textAlign: TextAlign.left,
                style: TextStyle(fontFamily: ThemeConfig.PROMPT_MEDUIM, fontSize: 14.sp)),
            SizedBox(height: 5),
            Text(DateTimeUtil.convertStringDateToThaiFormat(knowledge.knowledgesDateTimeLaunch),
                style: TextStyle(fontFamily: ThemeConfig.PROMPT_REGULAR, fontWeight: FontWeight.w600, fontSize: 10.sp)),
            SizedBox(height: 10),
            Obx(
              () => buildImageSlider(context, knowledge),
            ),
            SizedBox(height: 10),
            renderHtml(knowledge.knowledgesContent ?? ''),
            SizedBox(height: 10),
            Text('เอกสารเพิ่มเติม',
                textAlign: TextAlign.left, style: TextStyle(fontFamily: ThemeConfig.PROMPT_BOLD, fontSize: 13.sp)),
            SizedBox(height: 10),
            Container(
              height: 200,
              margin: const EdgeInsets.only(left: 20),
              child: ListView.builder(
                  itemCount: knowledge.knowledgesPdf?.length,
                  itemBuilder: (context, index) {
                    KnowledgesPdf pdf = knowledge.knowledgesPdf![index];
                    return Container(
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              style: TextStyle(
                                  fontFamily: ThemeConfig.PROMPT_REGULAR, fontSize: 14.sp, color: Colors.green),
                              text: pdf.pdfName,
                              recognizer: TapGestureRecognizer()
                                ..onTap = () async {
                                  await controller.launchInBrowser(pdf.pdfPath!);
                                },
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
            ),
          ],
        ),
      ),
    );
  }

  Widget renderHtml(String htmlData) {
    return Html(
      data: htmlData,
      style: {
        "table": Style(
          backgroundColor: const Color.fromARGB(0x50, 0xee, 0xee, 0xee),
        ),
        "th": Style(
          padding: HtmlPaddings.all(6),
          backgroundColor: Colors.grey,
        ),
        "td": Style(
          padding: HtmlPaddings.all(6),
          border: const Border(bottom: BorderSide(color: Colors.grey)),
        ),
        'h5': Style(maxLines: 2, textOverflow: TextOverflow.ellipsis),
        'flutter': Style(
          display: Display.block,
          fontSize: FontSize(5, Unit.em),
        ),
        ".second-table": Style(
          backgroundColor: Colors.transparent,
        ),
        ".second-table tr td:first-child": Style(
          fontWeight: FontWeight.bold,
          textAlign: TextAlign.end,
        ),
      },
      extensions: [],
      onLinkTap: (url, _, __) {
        debugPrint("Opening $url...");
      },
      onCssParseError: (css, messages) {
        debugPrint("css that errored: $css");
        debugPrint("error messages:");
        for (var element in messages) {
          debugPrint(element.toString());
        }
        return '';
      },
    );
  }

  Widget buildImageSlider(BuildContext context, Knowledge knowledge) {
    if (knowledge.knowledgesImages!.isEmpty) {
      return SizedBox();
    }
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Stack(children: [
        SizedBox(
          height: 200.h,
          width: double.infinity,
          child: CarouselSlider.builder(
            itemCount: knowledge.knowledgesImages?.length,
            options: CarouselOptions(
              autoPlay: true,
              aspectRatio: 1.1,
              enlargeCenterPage: false,
              // viewportFraction: 1,
              onPageChanged: (index, reason) {
                controller.currentSlidIndex(index);
              },
            ),
            itemBuilder: (context, index, realIdx) {
              KnowledgesImages image = knowledge.knowledgesImages![index];
              return GestureDetector(
                onTap: () {},
                child: Container(
                  decoration: BoxDecoration(color: Colors.transparent),
                  margin: EdgeInsets.zero,
                  child: CachedNetworkImage(
                    imageUrl: image.imageFile ?? ' ',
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
        ),
        buildIndicator(knowledge),
      ]),
    );
  }

  Widget buildIndicator(Knowledge knowledge) {
    return Positioned(
      bottom: 10,
      left: 0,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: knowledge.knowledgesImages!.asMap().entries.map((entry) {
          return GestureDetector(
            //onTap: () => controller.carouselController.animateToPage(entry.key),
            child: Container(
              width: 12.0,
              height: 12.0,
              margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: controller.currentSlidIndex.value == entry.key
                      ? Colors.green
                      : Colors.white.withOpacity(controller.currentSlidIndex.value == entry.key ? 0.9 : 0.9)),
            ),
          );
        }).toList(),
      ),
    );
  }
}
