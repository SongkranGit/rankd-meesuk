import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class XTextWidget extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight fontWeight;
  final Color? color;
  final TextOverflow? textOverflow;
  final int? maxLines;
  final TextAlign? textAlign;
  final double? letterSpacing;
  final TextDecoration? textDecoration;

  const XTextWidget({
    Key? key,
    required this.text,
    this.fontSize,
    this.fontWeight = FontWeight.normal,
    this.color,
    this.textOverflow,
    this.maxLines,
    this.textAlign,
    this.letterSpacing,
    this.textDecoration,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      overflow: textOverflow,
      maxLines: maxLines,
      textAlign: textAlign ?? TextAlign.start,
      style: GoogleFonts.kanit(
        decoration: textDecoration,
        fontSize: fontSize?.sp ?? 14.sp,
        letterSpacing: letterSpacing,
        fontWeight: fontWeight,
        color: color,
      ),
    );
  }
}
