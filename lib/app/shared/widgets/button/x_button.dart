import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';

class XButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String btnName;
  final double? minWidth;
  final double? minHeight;
  final double? radius;
  final int? fontSize;
  final double? padding;
  final Color? backgroundColor;

  const XButton({
    Key? key,
    required this.btnName,
    required this.onPressed,
    this.minWidth,
    this.radius,
    this.fontSize,
    this.padding,
    this.backgroundColor,
    this.minHeight,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (minWidth == null) {
      return buildButton(context);
    }
    return ConstrainedBox(
      constraints: BoxConstraints.tightFor(height: minHeight ?? 50, width: (minWidth != null) ? minWidth : 200),
      child: ElevatedButton(
        style: ButtonStyle(
          shape: MaterialStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius ?? 30),
            ),
          ),
          backgroundColor: MaterialStateProperty.all(backgroundColor ?? ThemeConfig.primaryColor),
          padding: MaterialStateProperty.all(EdgeInsets.all(padding ?? 14)),
        ),
        onPressed: () {
          onPressed();
        },
        child: Text(
          btnName,
          style: TextStyle(
              fontFamily: ThemeConfig.PROMPT_REGULAR,
              fontSize: (fontSize != null) ? fontSize!.sp : 16.sp,
              color: Colors.white),
        ),
      ),
    );
  }

  Widget buildButton(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        shape: MaterialStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius ?? 30),
          ),
        ),
        backgroundColor: MaterialStateProperty.all(backgroundColor ?? ThemeConfig.primaryColor),
        padding: MaterialStateProperty.all(EdgeInsets.all(padding ?? 14)),
      ),
      onPressed: () {
        onPressed();
      },
      child: Text(
        btnName,
        style: GoogleFonts.kanit(
          fontSize: (fontSize != null) ? fontSize!.sp : 16.sp,
          color: Colors.white,
        ),
      ),
    );
  }
}
