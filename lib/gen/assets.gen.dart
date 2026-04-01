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

  /// File path: assets/fonts/Inter.ttc
  String get inter => 'assets/fonts/Inter.ttc';

  /// File path: assets/fonts/SourceSansPro-Regular.ttf
  String get sourceSansProRegular => 'assets/fonts/SourceSansPro-Regular.ttf';

  /// List of all assets
  List<String> get values => [inter, sourceSansProRegular];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/02_Onboarding.png
  AssetGenImage get a02Onboarding =>
      const AssetGenImage('assets/images/02_Onboarding.png');

  /// File path: assets/images/22png.png
  AssetGenImage get a22png => const AssetGenImage('assets/images/22png.png');

  /// File path: assets/images/Background.png
  AssetGenImage get background =>
      const AssetGenImage('assets/images/Background.png');

  /// File path: assets/images/Background1.png
  AssetGenImage get background1 =>
      const AssetGenImage('assets/images/Background1.png');

  /// File path: assets/images/Frame1055.png
  AssetGenImage get frame1055 =>
      const AssetGenImage('assets/images/Frame1055.png');

  /// File path: assets/images/Google - Original.png
  AssetGenImage get googleOriginal =>
      const AssetGenImage('assets/images/Google - Original.png');

  /// File path: assets/images/HealthPal.png
  AssetGenImage get healthPal =>
      const AssetGenImage('assets/images/HealthPal.png');

  /// File path: assets/images/Image.png
  AssetGenImage get image => const AssetGenImage('assets/images/Image.png');

  /// File path: assets/images/Image2.png
  AssetGenImage get image2 => const AssetGenImage('assets/images/Image2.png');

  /// File path: assets/images/Image2111.png
  AssetGenImage get image2111 =>
      const AssetGenImage('assets/images/Image2111.png');

  /// File path: assets/images/LocationImage.png
  AssetGenImage get locationImage =>
      const AssetGenImage('assets/images/LocationImage.png');

  /// File path: assets/images/LocationImage1.png
  AssetGenImage get locationImage1 =>
      const AssetGenImage('assets/images/LocationImage1.png');

  /// File path: assets/images/LocationImage2.png
  AssetGenImage get locationImage2 =>
      const AssetGenImage('assets/images/LocationImage2.png');

  /// File path: assets/images/LocationImage3.png
  AssetGenImage get locationImage3 =>
      const AssetGenImage('assets/images/LocationImage3.png');

  /// File path: assets/images/Logo.png
  AssetGenImage get logo => const AssetGenImage('assets/images/Logo.png');

  /// File path: assets/images/MapImage.png
  AssetGenImage get mapImage =>
      const AssetGenImage('assets/images/MapImage.png');

  /// File path: assets/images/Splash.png
  AssetGenImage get splash => const AssetGenImage('assets/images/Splash.png');

  /// File path: assets/images/Vect22or.png
  AssetGenImage get vect22or =>
      const AssetGenImage('assets/images/Vect22or.png');

  /// File path: assets/images/Vector.png
  AssetGenImage get vector => const AssetGenImage('assets/images/Vector.png');

  /// File path: assets/images/doctor1.png
  AssetGenImage get doctor1 => const AssetGenImage('assets/images/doctor1.png');

  /// File path: assets/images/doctor2.png
  AssetGenImage get doctor2 => const AssetGenImage('assets/images/doctor2.png');

  /// File path: assets/images/doctor3.png
  AssetGenImage get doctor3 => const AssetGenImage('assets/images/doctor3.png');

  /// File path: assets/images/hospital.png
  AssetGenImage get hospital =>
      const AssetGenImage('assets/images/hospital.png');

  /// File path: assets/images/location.png
  AssetGenImage get location =>
      const AssetGenImage('assets/images/location.png');

  /// File path: assets/images/lock.png
  AssetGenImage get lock => const AssetGenImage('assets/images/lock.png');

  /// File path: assets/images/routing.png
  AssetGenImage get routing => const AssetGenImage('assets/images/routing.png');

  /// File path: assets/images/sms.png
  AssetGenImage get sms => const AssetGenImage('assets/images/sms.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    a02Onboarding,
    a22png,
    background,
    background1,
    frame1055,
    googleOriginal,
    healthPal,
    image,
    image2,
    image2111,
    locationImage,
    locationImage1,
    locationImage2,
    locationImage3,
    logo,
    mapImage,
    splash,
    vect22or,
    vector,
    doctor1,
    doctor2,
    doctor3,
    hospital,
    location,
    lock,
    routing,
    sms,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsFontsGen fonts = $AssetsFontsGen();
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
