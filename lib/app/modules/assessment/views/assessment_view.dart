import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/shared/widgets/header/common_header.dart';
import 'package:webview_flutter/webview_flutter.dart' show WebViewWidget;

import '../controllers/assessment_controller.dart';

class AssessmentView extends GetView<AssessmentController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(gradient: ThemeConfig.backgroundLinearGradient),
        child: Column(
          children: [
            CommonHeader(
              onPressQrcode: () {},
              title: 'แบบประเมิน',
            ),
            Expanded(
              child: buildBody(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildBody(BuildContext context) {
    return Container(
      child: WebViewWidget(
        controller: controller.webViewController,
        gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
          Factory<VerticalDragGestureRecognizer>(() => VerticalDragGestureRecognizer()),
          Factory<HorizontalDragGestureRecognizer>(() => HorizontalDragGestureRecognizer()),
          Factory<TapGestureRecognizer>(() => TapGestureRecognizer()),
        },
      ),
    );
  }
}
