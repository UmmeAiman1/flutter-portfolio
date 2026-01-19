import 'package:flutter/material.dart';


class AppTheme {
  // ---------------- COLORS ----------------
  static const Color backgroundColor = Colors.black;
  static const Color primaryTextColor = Colors.white;
  static const Color secondaryColor = Color(0xFFF5A83D); // buttons

  // ---------------- TEXT STYLES ----------------
  static const TextStyle headingStyle = TextStyle(
    fontSize: 36,
    fontWeight: FontWeight.w900,
    color: primaryTextColor,
  );

  static const TextStyle subheadingStyle = TextStyle(
    fontSize: 24,

    fontWeight: FontWeight.w600,
    color: primaryTextColor,
  );

  static const TextStyle bodyStyle = TextStyle(
    fontSize: 16,

    fontWeight: FontWeight.normal,
    color: primaryTextColor,
  );

  static const TextStyle buttonTextStyle = TextStyle(
    fontSize: 16,

    fontWeight: FontWeight.bold,
    color: Colors.black,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 13,

    fontWeight: FontWeight.normal,
    color: Colors.grey,
  );
   static const TextStyle bodyLabelSmall = TextStyle(
    fontSize: 10,

    fontWeight: FontWeight.normal,
    color: Colors.grey,
  );
  // ---------------- THEME DATA ----------------
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: backgroundColor,

    primaryColor: secondaryColor,
    textTheme: const TextTheme(
      displayLarge: headingStyle,

      headlineMedium: subheadingStyle,
      bodyLarge: bodyStyle,
      bodyMedium: bodyStyle,
      bodySmall: bodySmall,
      labelSmall: bodyLabelSmall
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: secondaryColor,
        foregroundColor: Colors.black,
        textStyle: buttonTextStyle,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
  );
}
