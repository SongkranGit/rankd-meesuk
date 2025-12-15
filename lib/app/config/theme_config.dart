import 'package:flutter/material.dart';

class ThemeConfig {
  ThemeConfig._();

  //Font Family
  static String PROMPT_THIN = 'Prompt-Thin';
  static String PROMPT_REGULAR = 'Prompt-Regular';
  static String PROMPT_MEDUIM = 'Prompt-Medium';
  static String PROMPT_BOLD = 'Prompt-Bold';

  static const Color primaryColor = Color(0xFF006667);
  static const Color primaryButtonColor = Color(0xFFC6D05C);
  static const Color primaryTextColor = Color(0xFF454545);
  static const Color borderColor = Color(0xFFC9C9C9);
  static const Color hintColor = Color(0xFFC9C9C9);

  //Primary
  static const Color _lightPrimaryColor = Color(0xFF6ABDB1);
  static const Color _darkPrimaryColor = Color(0xFF1a222d);

  //Secondary
  static const Color _lightSecondaryColor = Color(0xffffffff);
  static const Color _darkSecondaryColor = Color(0xFFd74315);

  //Background
  static const Color _lightBackgroundColor = Color(0xffffffff);

  //Border
  static const Color _lightBorderColor = Colors.grey;

  //Icon
  static const Color _lightIconColor = Color(0xff000000);

  //Text themes
  static final TextTheme _lightTextTheme = TextTheme();

  static const double borderRadius = 15.0;

  ///Light theme
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: _lightPrimaryColor,
    fontFamily: PROMPT_REGULAR,
    scaffoldBackgroundColor: _lightBackgroundColor,
    appBarTheme: AppBarTheme(
      backgroundColor: _lightPrimaryColor,
      // color: _lightBackgroundColor,
      iconTheme: IconThemeData(color: _lightIconColor),
    ),
    iconTheme: IconThemeData(
      color: _lightIconColor,
    ),
    textTheme: _lightTextTheme,
    dividerTheme: DividerThemeData(
      color: Colors.transparent,
    ),
  );

  static const LinearGradient backgroundLinearGradient = LinearGradient(
    colors: [
      Color(0xFF066C6C), // สีดำด้านบน
      Color(0xFF1A7D7A), // สีดำคงที่ 2/3 ของจอ
      Color(0xFF298984), // โทนดำ-น้ำตาลเข้ม
      Color(0xFF46A199), // น้ำตาลเข้ม
      Color(0xFF69BEB1), // เหลืองเข้มด้านล่าง
    ],
    stops: [0.0, 0.66, 0.76, 0.86, 1.0], // ควบคุมระยะการไล่สี
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
