import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../config/theme_config.dart';
import '../button/x_button_widget.dart';
import '../text/x_text_widget.dart';

class XAlertConfirmDialog {
  XAlertConfirmDialog._();

  static void dialog({
    required BuildContext context,
    required Function onOK,
    required Function onCancel,
    String? message,
    String? title,
    String? subTitle,
    String? okText,
    String? cancelText,
    Image? image,
    SvgPicture? svgPicture,
    Widget? contentWidget,
    Color? contentColor,
    Color? titleColor,
    Color? subTitleColor,
    Color? okButtonColor,
    Color? dialogBackgroundColor,
    bool? isPreventCloseDialog,
    ValueNotifier<String>? messageNotifier,
  }) {
    AwesomeDialog(
        context: context,
        headerAnimationLoop: false,
        dialogType: DialogType.noHeader,
        dismissOnTouchOutside: false,
        padding: const EdgeInsets.only(top: 10, bottom: 10),
        buttonsBorderRadius: const BorderRadius.all(Radius.circular(20)),
        dialogBackgroundColor: dialogBackgroundColor ?? Colors.white,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            image ?? const SizedBox(),
            svgPicture ?? const SizedBox(),
            if (title != null) ...[
              XTextWidget(text: title, fontSize: 16, color: titleColor ?? ThemeConfig.primaryTextColor),
              const SizedBox(height: 10),
            ],
            if (subTitle != null) ...[
              XTextWidget(text: subTitle, fontSize: 13, color: subTitleColor ?? ThemeConfig.primaryTextColor),
              const SizedBox(height: 10),
            ],
            if (contentWidget != null) ...[
              const SizedBox(height: 10),
              contentWidget,
            ],
            if (messageNotifier != null) ...{
              ValueListenableBuilder<String>(
                  valueListenable: messageNotifier,
                  builder: (context, message, _) {
                    return XTextWidget(text: message, fontSize: 13, color: Colors.red);
                  }),
            },
            if (message != null) ...{
              Padding(
                padding: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 10),
                child: XTextWidget(
                  text: message ?? '',
                  fontSize: 14,
                  textAlign: TextAlign.center,
                  color: contentColor ?? ThemeConfig.primaryTextColor,
                ),
              ),
            }
          ],
        ),
        btnOk: XButtonWidget(
          btnName: okText ?? 'ตกลง'.tr,
          height: 40,
          padding: 5,
          fontSize: 13,
          fontColor: Colors.white,
          backgroundColor: ThemeConfig.primaryColor,
          radius: 10,
          onPressed: () {
            if (isPreventCloseDialog == null || isPreventCloseDialog == false) {
              Navigator.pop(context);
            }
            onOK();
          },
        ),
        btnCancel: XButtonWidget(
          btnName: cancelText ?? 'ยกเลิก'.tr,
          padding: 5,
          height: 40,
          fontSize: 13,
          //   buttonType: XButtonType.OutlinedButton,
          fontColor: Colors.white,
          backgroundColor: Colors.red,
          radius: 10,
          onPressed: () {
            Navigator.pop(context);
            onCancel();
          },
        )).show();
  }
}
