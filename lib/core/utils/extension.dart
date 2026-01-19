import 'package:flutter/material.dart';

extension ContextExtension on BuildContext {
  Size get screenSize => MediaQuery.of(this).size;
  double get screenHeight => MediaQuery.of(this).size.height;
  double get screenWidth => MediaQuery.of(this).size.width;

  EdgeInsets get paddingAllSmall => const EdgeInsets.all(8.0);
  EdgeInsets get paddingAllMedium => const EdgeInsets.all(16.0);
  EdgeInsets get paddingAllLarge => const EdgeInsets.all(24.0);
}

extension StringExtension on String {
  bool get isValidEmail {
    final emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");
    return emailRegex.hasMatch(this);
  }

  bool get isNotEmptyOrNull => trim().isNotEmpty;
}
