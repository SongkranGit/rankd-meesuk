import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../config/theme_config.dart';

enum XButtonType {
  OutlinedButton,
  ElevatedButton,
  CircleButton,
  CircleOutlinedButton,
}

class XButtonWidget extends StatelessWidget {
  final VoidCallback onPressed;
  final String btnName;
  final double? minWidth;
  final double? height;
  final double radius;
  final int fontSize;
  final FontWeight fontWeight;
  final double padding;
  final Color? fontColor;
  final Color? backgroundColor;
  final bool isActive;
  final XButtonType buttonType;
  final Image? image;
  final Icon? icon;
  final Color? borderColor;

  const XButtonWidget(
      {Key? key,
      required this.btnName,
      required this.onPressed,
      this.minWidth,
      this.radius = 30.00,
      this.fontSize = 14,
      this.fontWeight = FontWeight.w500,
      this.padding = 0,
      this.backgroundColor,
      this.borderColor,
      this.height = 52,
      this.isActive = true,
      this.fontColor,
      this.buttonType = XButtonType.ElevatedButton,
      this.image,
      this.icon})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (minWidth == null) {
      return buildButton(context, buttonType);
    }
    return ConstrainedBox(
      constraints: BoxConstraints.tightForFinite(width: minWidth!),
      child: buildButton(context, buttonType),
    );
  }

  Widget buildButton(BuildContext context, XButtonType buttonType) {
    switch (buttonType) {
      case XButtonType.ElevatedButton:
        {
          return ConstrainedBox(
            constraints: BoxConstraints.tightFor(height: height),
            child: ElevatedButton(
              style: ButtonStyle(
                shape: MaterialStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(radius),
                  ),
                ),
                backgroundColor: MaterialStateProperty.all(isActive ? backgroundColor : ThemeConfig.borderColor),
                padding: MaterialStateProperty.all(EdgeInsets.all(padding)),
              ),
              onPressed: () {
                onPressed();
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (image != null) ...[
                    image!,
                    const SizedBox(width: 10),
                  ],
                  if (icon != null) ...[
                    icon!,
                    const SizedBox(width: 10),
                  ],
                  Text(
                    btnName,
                    style: GoogleFonts.kanit(
                      fontSize: fontSize!.sp,
                      fontWeight: fontWeight,
                      color: fontColor ?? (isActive ? Colors.white : ThemeConfig.hintColor),
                    ),
                  ),
                ],
              ),
            ),
          );
        }
      case XButtonType.OutlinedButton:
        {
          return OutlinedButton(
            style: ButtonStyle(
              shape: MaterialStateProperty.all(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(radius),
                ),
              ),
              // backgroundColor: MaterialStateProperty.all(backgroundColor),
              padding: MaterialStateProperty.all(EdgeInsets.all(padding)),
              side: MaterialStateProperty.all(BorderSide(
                color: borderColor!,
                width: 1,
                style: BorderStyle.solid,
              )),
            ),
            onPressed: () {
              onPressed();
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (image != null) ...[
                  image!,
                  const SizedBox(width: 10),
                ],
                if (icon != null) ...[
                  icon!,
                  const SizedBox(width: 10),
                ],
                Text(
                  btnName,
                  style: GoogleFonts.kanit(
                    fontSize: fontSize!.sp,
                    fontWeight: fontWeight,
                    color: fontColor ?? (isActive ? Colors.white : ThemeConfig.hintColor),
                  ),
                ),
              ],
            ),
          );
        }
      default:
        {
          return const SizedBox();
        }
    }
  }
}
