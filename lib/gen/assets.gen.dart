// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsFontsGen {
  const $AssetsFontsGen();

  /// File path: assets/fonts/OFL.txt
  String get ofl => 'assets/fonts/OFL.txt';

  /// File path: assets/fonts/Prompt-Bold.ttf
  String get promptBold => 'assets/fonts/Prompt-Bold.ttf';

  /// File path: assets/fonts/Prompt-Medium.ttf
  String get promptMedium => 'assets/fonts/Prompt-Medium.ttf';

  /// File path: assets/fonts/Prompt-Regular.ttf
  String get promptRegular => 'assets/fonts/Prompt-Regular.ttf';

  /// File path: assets/fonts/Prompt-Thin.ttf
  String get promptThin => 'assets/fonts/Prompt-Thin.ttf';

  /// List of all assets
  List<String> get values =>
      [ofl, promptBold, promptMedium, promptRegular, promptThin];
}

class $AssetsHtmlGen {
  const $AssetsHtmlGen();

  /// File path: assets/html/webview.html
  String get webview => 'assets/html/webview.html';

  /// List of all assets
  List<String> get values => [webview];
}

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/icon_assessment.svg
  String get iconAssessment => 'assets/icons/icon_assessment.svg';

  /// File path: assets/icons/icon_exit.svg
  String get iconExit => 'assets/icons/icon_exit.svg';

  /// File path: assets/icons/icon_home.svg
  String get iconHome => 'assets/icons/icon_home.svg';

  /// File path: assets/icons/icon_knowlege.svg
  String get iconKnowlege => 'assets/icons/icon_knowlege.svg';

  /// File path: assets/icons/icon_news.svg
  String get iconNews => 'assets/icons/icon_news.svg';

  /// File path: assets/icons/icon_notification.svg
  String get iconNotification => 'assets/icons/icon_notification.svg';

  /// File path: assets/icons/icon_officer.svg
  String get iconOfficer => 'assets/icons/icon_officer.svg';

  /// File path: assets/icons/icon_people.svg
  String get iconPeople => 'assets/icons/icon_people.svg';

  /// File path: assets/icons/icon_profile.svg
  String get iconProfile => 'assets/icons/icon_profile.svg';

  /// File path: assets/icons/icon_qrcode.svg
  String get iconQrcode => 'assets/icons/icon_qrcode.svg';

  /// List of all assets
  List<String> get values => [
        iconAssessment,
        iconExit,
        iconHome,
        iconKnowlege,
        iconNews,
        iconNotification,
        iconOfficer,
        iconPeople,
        iconProfile,
        iconQrcode
      ];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// Directory path: assets/images/2x
  $AssetsImages2xGen get a2x => const $AssetsImages2xGen();

  /// Directory path: assets/images/3x
  $AssetsImages3xGen get a3x => const $AssetsImages3xGen();

  /// File path: assets/images/assessment.png
  AssetGenImage get assessment =>
      const AssetGenImage('assets/images/assessment.png');

  /// File path: assets/images/chat.png
  AssetGenImage get chat => const AssetGenImage('assets/images/chat.png');

  /// File path: assets/images/rankd-logo-2.png
  AssetGenImage get rankdLogo2 =>
      const AssetGenImage('assets/images/rankd-logo-2.png');

  /// File path: assets/images/rankd-logo-large-text.png
  AssetGenImage get rankdLogoLargeText =>
      const AssetGenImage('assets/images/rankd-logo-large-text.png');

  /// File path: assets/images/rankd-logo-large.png
  AssetGenImage get rankdLogoLarge =>
      const AssetGenImage('assets/images/rankd-logo-large.png');

  /// File path: assets/images/rankd-logo.png
  AssetGenImage get rankdLogo =>
      const AssetGenImage('assets/images/rankd-logo.png');

  /// File path: assets/images/splash_screen_logo.png
  AssetGenImage get splashScreenLogo =>
      const AssetGenImage('assets/images/splash_screen_logo.png');

  /// List of all assets
  List<AssetGenImage> get values => [
        assessment,
        chat,
        rankdLogo2,
        rankdLogoLargeText,
        rankdLogoLarge,
        rankdLogo,
        splashScreenLogo
      ];
}

class $AssetsImages2xGen {
  const $AssetsImages2xGen();

  /// File path: assets/images/2x/rankd-logo-2@2x.png
  AssetGenImage get rankdLogo22x =>
      const AssetGenImage('assets/images/2x/rankd-logo-2@2x.png');

  /// File path: assets/images/2x/rankd-logo@2x.png
  AssetGenImage get rankdLogo2x =>
      const AssetGenImage('assets/images/2x/rankd-logo@2x.png');

  /// List of all assets
  List<AssetGenImage> get values => [rankdLogo22x, rankdLogo2x];
}

class $AssetsImages3xGen {
  const $AssetsImages3xGen();

  /// File path: assets/images/3x/rankd-logo-2@3x.png
  AssetGenImage get rankdLogo23x =>
      const AssetGenImage('assets/images/3x/rankd-logo-2@3x.png');

  /// File path: assets/images/3x/rankd-logo@3x.png
  AssetGenImage get rankdLogo3x =>
      const AssetGenImage('assets/images/3x/rankd-logo@3x.png');

  /// List of all assets
  List<AssetGenImage> get values => [rankdLogo23x, rankdLogo3x];
}

class Assets {
  const Assets._();

  static const $AssetsFontsGen fonts = $AssetsFontsGen();
  static const $AssetsHtmlGen html = $AssetsHtmlGen();
  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({
    AssetBundle? bundle,
    String? package,
  }) {
    return AssetImage(
      _assetName,
      bundle: bundle,
      package: package,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}
