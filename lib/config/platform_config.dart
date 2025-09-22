import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class PlatformConfig {
  static bool get isAndroid => defaultTargetPlatform == TargetPlatform.android;
  static bool get isIOS => defaultTargetPlatform == TargetPlatform.iOS;
  static bool get isWeb => kIsWeb;
  static bool get isDesktop =>
      isWeb ||
      defaultTargetPlatform == TargetPlatform.windows ||
      defaultTargetPlatform == TargetPlatform.macOS ||
      defaultTargetPlatform == TargetPlatform.linux;

  static EdgeInsets get safeAreaPadding => EdgeInsets.only(
        top: MediaQueryData.fromWindow(WidgetsBinding.instance.window)
            .padding
            .top,
        bottom: MediaQueryData.fromWindow(WidgetsBinding.instance.window)
            .padding
            .bottom,
      );

  static double get statusBarHeight =>
      MediaQueryData.fromWindow(WidgetsBinding.instance.window).padding.top;
  static double get bottomPadding =>
      MediaQueryData.fromWindow(WidgetsBinding.instance.window).padding.bottom;

  // Platform-specific colors
  static Color get primaryColor => isIOS ? Colors.blue : Colors.blue;
  static Color get accentColor => isIOS ? Colors.blueAccent : Colors.blueAccent;
  static Color get backgroundColor => Colors.white;
  static Color get surfaceColor => Colors.white;

  // Platform-specific text styles
  static TextStyle get titleStyle => TextStyle(
        fontSize: isWeb ? 24.0 : 20.0,
        fontWeight: FontWeight.bold,
        fontFamily: isIOS ? 'SF Pro Display' : 'Roboto',
      );

  static TextStyle get bodyStyle => TextStyle(
        fontSize: isWeb ? 16.0 : 14.0,
        fontFamily: isIOS ? 'SF Pro Text' : 'Roboto',
      );

  // Platform-specific spacing
  static double get defaultPadding => isWeb ? 24.0 : 16.0;
  static double get defaultMargin => isWeb ? 16.0 : 12.0;
  static double get defaultSpacing => isWeb ? 20.0 : 16.0;

  // Platform-specific animations
  static Duration get defaultAnimationDuration =>
      isWeb ? Duration(milliseconds: 300) : Duration(milliseconds: 250);

  static Curve get defaultAnimationCurve =>
      isIOS ? Curves.easeInOut : Curves.fastOutSlowIn;

  // Platform-specific navigation
  static bool get useBottomNavigation => !isWeb;
  static bool get useSideNavigation => isWeb;

  // Platform-specific gestures
  static bool get supportPullToRefresh => !isWeb;
  static bool get supportSwipeGestures => !isWeb;

  // Platform-specific performance settings
  static bool get enableImageCaching => true;
  static FilterQuality get defaultFilterQuality =>
      isWeb ? FilterQuality.medium : FilterQuality.high;

  // Platform-specific accessibility
  static bool get enableAccessibility => true;
  static double get minimumTouchTarget => isWeb ? 44.0 : 48.0;

  // Platform-specific theming
  static ThemeData get lightTheme => ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
        primaryColor: primaryColor,
        colorScheme: ColorScheme.fromSwatch(
          brightness: Brightness.light,
        ).copyWith(
          secondary: accentColor,
        ),
        scaffoldBackgroundColor: backgroundColor,
        fontFamily: isIOS ? 'SF Pro Text' : 'Roboto',
        appBarTheme: AppBarTheme(
          elevation: isWeb ? 0 : 4,
          backgroundColor: backgroundColor,
          foregroundColor: Colors.black,
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: backgroundColor,
          selectedItemColor: primaryColor,
          unselectedItemColor: Colors.grey,
          elevation: isWeb ? 0 : 8,
        ),
        cardTheme: CardThemeData(
          elevation: isWeb ? 2 : 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(isWeb ? 8 : 12),
          ),
        ),
      );

  static ThemeData get darkTheme => ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
        primaryColor: primaryColor,
        colorScheme: ColorScheme.fromSwatch(
          brightness: Brightness.dark,
        ).copyWith(
          secondary: accentColor,
        ),
        scaffoldBackgroundColor: Colors.grey[900],
        fontFamily: isIOS ? 'SF Pro Text' : 'Roboto',
        appBarTheme: AppBarTheme(
          elevation: isWeb ? 0 : 4,
          backgroundColor: Colors.grey[900],
          foregroundColor: Colors.white,
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: Colors.grey[900],
          selectedItemColor: primaryColor,
          unselectedItemColor: Colors.grey,
          elevation: isWeb ? 0 : 8,
        ),
        cardTheme: CardThemeData(
          elevation: isWeb ? 2 : 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(isWeb ? 8 : 12),
          ),
        ),
      );
}
