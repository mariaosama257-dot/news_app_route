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

  /// File path: assets/fonts/Inter_Bold.ttf
  String get interBold => 'assets/fonts/Inter_Bold.ttf';

  /// File path: assets/fonts/Inter_Medium.ttf
  String get interMedium => 'assets/fonts/Inter_Medium.ttf';

  /// File path: assets/fonts/Inter_Regular.ttf
  String get interRegular => 'assets/fonts/Inter_Regular.ttf';

  /// File path: assets/fonts/Inter_SemiBold.ttf
  String get interSemiBold => 'assets/fonts/Inter_SemiBold.ttf';

  /// List of all assets
  List<String> get values => [
    interBold,
    interMedium,
    interRegular,
    interSemiBold,
  ];
}

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/arrow_icn.png
  AssetGenImage get arrowIcn =>
      const AssetGenImage('assets/icons/arrow_icn.png');

  /// File path: assets/icons/home.png
  AssetGenImage get home => const AssetGenImage('assets/icons/home.png');

  /// File path: assets/icons/language.png
  AssetGenImage get language =>
      const AssetGenImage('assets/icons/language.png');

  /// File path: assets/icons/list.png
  AssetGenImage get list => const AssetGenImage('assets/icons/list.png');

  /// File path: assets/icons/remove.png
  AssetGenImage get remove => const AssetGenImage('assets/icons/remove.png');

  /// File path: assets/icons/search_icn.png
  AssetGenImage get searchIcn =>
      const AssetGenImage('assets/icons/search_icn.png');

  /// File path: assets/icons/theme.png
  AssetGenImage get theme => const AssetGenImage('assets/icons/theme.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    arrowIcn,
    home,
    language,
    list,
    remove,
    searchIcn,
    theme,
  ];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/app_logo_img.png
  AssetGenImage get appLogoImg =>
      const AssetGenImage('assets/images/app_logo_img.png');

  /// File path: assets/images/business_img.png
  AssetGenImage get businessImg =>
      const AssetGenImage('assets/images/business_img.png');

  /// File path: assets/images/busniess_Light.png
  AssetGenImage get busniessLight =>
      const AssetGenImage('assets/images/busniess_Light.png');

  /// File path: assets/images/entertainment_Light.png
  AssetGenImage get entertainmentLight =>
      const AssetGenImage('assets/images/entertainment_Light.png');

  /// File path: assets/images/entertainment_img.png
  AssetGenImage get entertainmentImg =>
      const AssetGenImage('assets/images/entertainment_img.png');

  /// File path: assets/images/example.png
  AssetGenImage get example => const AssetGenImage('assets/images/example.png');

  /// File path: assets/images/general_Light.png
  AssetGenImage get generalLight =>
      const AssetGenImage('assets/images/general_Light.png');

  /// File path: assets/images/general_img.png
  AssetGenImage get generalImg =>
      const AssetGenImage('assets/images/general_img.png');

  /// File path: assets/images/health_Light.png
  AssetGenImage get healthLight =>
      const AssetGenImage('assets/images/health_Light.png');

  /// File path: assets/images/health_img.png
  AssetGenImage get healthImg =>
      const AssetGenImage('assets/images/health_img.png');

  /// File path: assets/images/science_Light.png
  AssetGenImage get scienceLight =>
      const AssetGenImage('assets/images/science_Light.png');

  /// File path: assets/images/science_img.png
  AssetGenImage get scienceImg =>
      const AssetGenImage('assets/images/science_img.png');

  /// File path: assets/images/sport_Light.png
  AssetGenImage get sportLight =>
      const AssetGenImage('assets/images/sport_Light.png');

  /// File path: assets/images/sports_img.png
  AssetGenImage get sportsImg =>
      const AssetGenImage('assets/images/sports_img.png');

  /// File path: assets/images/technology_Light.png
  AssetGenImage get technologyLight =>
      const AssetGenImage('assets/images/technology_Light.png');

  /// File path: assets/images/technology_img.png
  AssetGenImage get technologyImg =>
      const AssetGenImage('assets/images/technology_img.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    appLogoImg,
    businessImg,
    busniessLight,
    entertainmentLight,
    entertainmentImg,
    example,
    generalLight,
    generalImg,
    healthLight,
    healthImg,
    scienceLight,
    scienceImg,
    sportLight,
    sportsImg,
    technologyLight,
    technologyImg,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsFontsGen fonts = $AssetsFontsGen();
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

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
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
