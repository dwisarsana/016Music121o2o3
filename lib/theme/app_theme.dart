import 'package:flutter/cupertino.dart';

class AppTheme {
  // Color System
  static const Color deepStudioBlack = Color(0xFF0E1114);
  static const Color graphitePanel = Color(0xFF1B2127);
  static const Color audioPurple = Color(0xFF7B5CFF);
  static const Color electricBlue = Color(0xFF36C7FF);
  static const Color softNeonCyan = Color(0xFF00FFFF);
  static const Color warmLEDAmber = Color(0xFFFF9E00);

  static const CupertinoThemeData themeData = CupertinoThemeData(
    brightness: Brightness.dark,
    primaryColor: audioPurple,
    primaryContrastingColor: CupertinoColors.white,
    scaffoldBackgroundColor: deepStudioBlack,
    barBackgroundColor: deepStudioBlack,
    textTheme: CupertinoTextThemeData(
      textStyle: TextStyle(
        fontFamily: '.SF Pro Text',
        color: CupertinoColors.white,
        fontSize: 16.0,
      ),
      navTitleTextStyle: TextStyle(
        fontFamily: '.SF Pro Display',
        color: CupertinoColors.white,
        fontSize: 28.0,
        fontWeight: FontWeight.bold,
      ),
      navLargeTitleTextStyle: TextStyle(
        fontFamily: '.SF Pro Display',
        color: CupertinoColors.white,
        fontSize: 34.0,
        fontWeight: FontWeight.bold,
      ),
    ),
  );

  static BoxDecoration panelDecoration = BoxDecoration(
    color: graphitePanel,
    borderRadius: BorderRadius.circular(26.0),
    boxShadow: [
      BoxShadow(
        color: audioPurple.withOpacity(0.05),
        blurRadius: 10,
        spreadRadius: 1,
      ),
    ],
  );

  static BoxDecoration glassCardDecoration = BoxDecoration(
    color: graphitePanel.withOpacity(0.7),
    borderRadius: BorderRadius.circular(32.0),
    border: Border.all(color: CupertinoColors.white.withOpacity(0.1), width: 1),
    boxShadow: [
      BoxShadow(
        color: CupertinoColors.black.withOpacity(0.5),
        blurRadius: 20,
        spreadRadius: -5,
      ),
    ],
  );

  static BoxDecoration glowDecoration(Color color) {
    return BoxDecoration(
      color: graphitePanel,
      borderRadius: BorderRadius.circular(26.0),
      boxShadow: [
        BoxShadow(
          color: color.withOpacity(0.3),
          blurRadius: 15,
          spreadRadius: 2,
        ),
      ],
      border: Border.all(color: color.withOpacity(0.5), width: 1),
    );
  }
}
