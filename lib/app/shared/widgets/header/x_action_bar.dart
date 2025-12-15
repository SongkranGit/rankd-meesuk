import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/gen/assets.gen.dart';

import '../text/x_text_widget.dart';

class XActionBarWidget extends StatefulWidget implements PreferredSizeWidget {
  @override
  Size get preferredSize => const Size.fromHeight(60);
  final String title;
  final bool? isShowBackButton;
  final String? pathIcon;
  final double? iconWidth;
  final VoidCallback? onCallback;
  final double? titleFrontSize;
  final FontWeight? titleFontWeight;

  const XActionBarWidget({
    Key? key,
    required this.title,
    this.isShowBackButton,
    this.pathIcon,
    this.iconWidth,
    this.onCallback,
    this.titleFrontSize,
    this.titleFontWeight,
  }) : super(key: key);

  @override
  XActionBarState createState() => XActionBarState();
}

class XActionBarState extends State<XActionBarWidget> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      centerTitle: true,
      automaticallyImplyLeading: false,
      leadingWidth: widget.iconWidth ?? 45,
      flexibleSpace: Image(
        image: AssetImage(Assets.images.rankdLogo.path),
        fit: BoxFit.cover,
      ),
      backgroundColor: Colors.transparent,
      leading: widget.isShowBackButton != null && widget.isShowBackButton!
          ? GestureDetector(
              onTap: () {
                widget.onCallback != null ? widget.onCallback!() : Get.back();
              },
              child: const Padding(
                padding: EdgeInsets.only(left: 20),
                child: Icon(Icons.arrow_back_ios, color: Color(0xFF121212)),
              ),
            )
          : null,
      title: XTextWidget(
        text: widget.title,
        color: ThemeConfig.primaryTextColor,
        fontSize: widget.titleFrontSize ?? 16,
        fontWeight: widget.titleFontWeight ?? FontWeight.w600,
      ),
    );
  }
}
