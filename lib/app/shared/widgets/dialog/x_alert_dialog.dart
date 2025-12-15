import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';

import '../text/x_text_widget.dart';

class XAlertDialog {
  XAlertDialog._();

  static void dialog({
    required BuildContext context,
    required Function onOK,
    String? message,
    String? title,
    Color? titleColor,
    Image? image,
    SvgPicture? svgPicture,
    String? btnOkText,
    Widget? contentWidget,
    double? fontSize,
  }) {
    AwesomeDialog(
      context: context,
      headerAnimationLoop: false,
      dialogType: DialogType.noHeader,
      dismissOnTouchOutside: false,
      padding: const EdgeInsets.only(bottom: 10),
      dialogBackgroundColor: Colors.white,
      buttonsBorderRadius: const BorderRadius.all(Radius.circular(20)),
      body: Column(
        children: [
          image ?? const SizedBox(),
          svgPicture ?? const SizedBox(),
          title != null
              ? XTextWidget(text: title, fontSize: 16, color: titleColor ?? ThemeConfig.primaryTextColor)
              : const SizedBox(),
          if (contentWidget != null) ...{
            contentWidget
          } else ...{
            if (message != null) ...{
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20, top: 5),
                child: XTextWidget(
                  text: message ?? '',
                  fontSize: fontSize ?? 13,
                  textAlign: TextAlign.center,
                  color: ThemeConfig.primaryTextColor,
                ),
              )
            }
          }
        ],
      ),
      btnOkOnPress: () {
        onOK();
      },
      btnOkColor: ThemeConfig.primaryTextColor,
      btnOkText: btnOkText ?? 'btn_ok'.tr,
    ).show();
  }

  static void dialogX({
    String? title,
    Image? image,
    SvgPicture? svgPicture,
    Widget? contentWidget,
    String? message,
    double? fontSize,
    String? okText,
    Color? okButtonColor,
    double? buttonOkWidth,
    required Function() onOK,
  }) {
    final isDark = Get.context!.isDarkMode;
    Get.dialog(
      barrierDismissible: false,
      FractionallySizedBox(
        widthFactor: 0.8, // 80% ของหน้าจอ
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: const BorderSide(color: Color(0xFFECC61A), width: 2),
          ),
          backgroundColor: isDark ? Colors.black : Colors.white,
          title: title != null
              ? XTextWidget(
                  text: title,
                  textAlign: TextAlign.center,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: ThemeConfig.primaryTextColor,
                )
              : null,
          contentPadding: const EdgeInsets.all(10),
          content: IntrinsicWidth(
            child: IntrinsicHeight(
              child: Column(
                mainAxisSize: MainAxisSize.min, // <<< สำคัญ
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (image != null) ...{
                    image,
                    const SizedBox(height: 5),
                  },
                  if (svgPicture != null) ...{
                    svgPicture,
                    const SizedBox(height: 5),
                  },
                  if (contentWidget != null)
                    contentWidget
                  else if (message != null) ...{
                    Padding(
                      padding: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 10, top: 10),
                      child: XTextWidget(
                        text: message ?? '',
                        fontSize: 14,
                        textAlign: TextAlign.center,
                        color: ThemeConfig.primaryTextColor,
                      ),
                    ),
                  },
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.center,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: okButtonColor ?? const Color(0xFFECC61A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(ThemeConfig.borderRadius),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        minimumSize: Size.zero,
                      ),
                      child: XTextWidget(text: okText ?? 'btn_ok'.tr, color: Colors.black),
                      onPressed: () {
                        Get.back();
                        onOK();
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
