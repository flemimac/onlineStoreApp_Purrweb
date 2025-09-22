import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'responsive.dart';

class ResponsiveImage extends StatelessWidget {
  final String assetPath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final String? semanticLabel;
  final bool excludeFromSemantics;
  final Color? color;
  final BlendMode? colorBlendMode;
  final ImageRepeat repeat;
  final Rect? centerSlice;
  final bool matchTextDirection;
  final bool gaplessPlayback;
  final FilterQuality filterQuality;
  final bool isAntiAlias;

  const ResponsiveImage(
    this.assetPath, {
    Key? key,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.semanticLabel,
    this.excludeFromSemantics = false,
    this.color,
    this.colorBlendMode,
    this.repeat = ImageRepeat.noRepeat,
    this.centerSlice,
    this.matchTextDirection = false,
    this.gaplessPlayback = false,
    this.filterQuality = FilterQuality.low,
    this.isAntiAlias = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final devicePixelRatio = MediaQuery.of(context).devicePixelRatio;
    final isHighDensity = devicePixelRatio > 2.0;

    String imagePath = assetPath;

    FilterQuality quality = filterQuality;
    if (isHighDensity && !assetPath.contains('@')) {
      quality = FilterQuality.high;
    }

    return Image.asset(
      imagePath,
      width: _getResponsiveWidth(context),
      height: _getResponsiveHeight(context),
      fit: fit,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      color: color,
      colorBlendMode: colorBlendMode,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      filterQuality: quality,
      isAntiAlias: isAntiAlias,
    );
  }

  double? _getResponsiveWidth(BuildContext context) {
    if (width == null) return null;

    return ResponsiveHelper.getResponsiveValue(
      context,
      mobile: width!,
      tablet: width! * 1.1,
      desktop: width! * 1.2,
      largeDesktop: width! * 1.3,
    );
  }

  double? _getResponsiveHeight(BuildContext context) {
    if (height == null) return null;

    return ResponsiveHelper.getResponsiveValue(
      context,
      mobile: height!,
      tablet: height! * 1.1,
      desktop: height! * 1.2,
      largeDesktop: height! * 1.3,
    );
  }
}

class ResponsiveImageNetwork extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final String? semanticLabel;
  final bool excludeFromSemantics;
  final Color? color;
  final BlendMode? colorBlendMode;
  final ImageRepeat repeat;
  final Rect? centerSlice;
  final bool matchTextDirection;
  final bool gaplessPlayback;
  final FilterQuality filterQuality;
  final bool isAntiAlias;
  final Widget? placeholder;
  final Widget? errorWidget;

  const ResponsiveImageNetwork(
    this.imageUrl, {
    Key? key,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.semanticLabel,
    this.excludeFromSemantics = false,
    this.color,
    this.colorBlendMode,
    this.repeat = ImageRepeat.noRepeat,
    this.centerSlice,
    this.matchTextDirection = false,
    this.gaplessPlayback = false,
    this.filterQuality = FilterQuality.low,
    this.isAntiAlias = false,
    this.placeholder,
    this.errorWidget,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final devicePixelRatio = MediaQuery.of(context).devicePixelRatio;
    final isHighDensity = devicePixelRatio > 2.0;

    // Adjust quality based on device density
    FilterQuality quality = isHighDensity
        ? FilterQuality.high
        : FilterQuality.medium;

    return Image.network(
      imageUrl,
      width: _getResponsiveWidth(context),
      height: _getResponsiveHeight(context),
      fit: fit,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      color: color,
      colorBlendMode: colorBlendMode,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      filterQuality: quality,
      isAntiAlias: isAntiAlias,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return placeholder ??
            Center(
              child: CircularProgressIndicator(
                value: loadingProgress.expectedTotalBytes != null
                    ? loadingProgress.cumulativeBytesLoaded /
                          loadingProgress.expectedTotalBytes!
                    : null,
              ),
            );
      },
      errorBuilder: (context, error, stackTrace) {
        return errorWidget ??
            Center(child: Icon(Icons.error, color: Colors.red));
      },
    );
  }

  double? _getResponsiveWidth(BuildContext context) {
    if (width == null) return null;

    return ResponsiveHelper.getResponsiveValue(
      context,
      mobile: width!,
      tablet: width! * 1.1,
      desktop: width! * 1.2,
      largeDesktop: width! * 1.3,
    );
  }

  double? _getResponsiveHeight(BuildContext context) {
    if (height == null) return null;

    return ResponsiveHelper.getResponsiveValue(
      context,
      mobile: height!,
      tablet: height! * 1.1,
      desktop: height! * 1.2,
      largeDesktop: height! * 1.3,
    );
  }
}
