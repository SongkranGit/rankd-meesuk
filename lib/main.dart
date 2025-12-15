import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:rankdmeesuk/app/modules/splash/controllers/splash_screen_controller.dart';
import 'package:rankdmeesuk/app/modules/splash/views/splash_screen_view.dart';

import 'app/config/theme_config.dart';
import 'app/routes/app_pages.dart';
import 'initialize_bindings.dart';

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Intl.defaultLocale = "th";
  initializeDateFormatting();
  await GetStorage.init();
  HttpOverrides.global = MyHttpOverrides();
  InitializeBindings().dependencies();
  runApp(MyApp());
}

class MyApp extends GetWidget<SplashScreenController> {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      builder: (context, child) => GestureDetector(
        onTap: () {
          FocusScopeNode currentFocus = FocusScope.of(context);
          if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
            FocusManager.instance.primaryFocus?.unfocus();
          }
        },
        child: GetMaterialApp(
            title: "RankD",
            theme: ThemeConfig.lightTheme,
            themeMode: ThemeMode.system,
            debugShowCheckedModeBanner: false,
            getPages: AppPages.routes,
            home: SplashScreenView()),
      ),
    );
  }
}
