import 'package:flutter/material.dart';
import 'package:portfolio/core/utils/extension.dart';
import '../config/app_theme.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double? width; // Optional: responsive fallback
  final double? height; // Optional: responsive fallback
  final double borderRadius; // default rounded corners
  final Color? backgroundColor;
  final Color? borderColor; // Optional: override default color
  final Color? textColor; // Optional: override text color
  final double fontSize; // Optional: text size
  final FontWeight fontWeight; // Optional: text weight

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.width,
    this.height,
    this.borderRadius = 8.0,
    this.backgroundColor,
    this.textColor,
    this.fontSize = 16,
    this.fontWeight = FontWeight.bold,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    // Responsive sizing if width/height not provided
    final double buttonWidth = width ?? context.screenWidth * 0.25;
    final double buttonHeight = height ?? context.screenHeight * 0.065;

    return SizedBox(
      width: buttonWidth,
      height: buttonHeight,
      child: ElevatedButton(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
            if (states.contains(WidgetState.hovered)) {
              return AppTheme.secondaryColor;
            }
            return backgroundColor ?? Colors.transparent;
          }),
          foregroundColor: WidgetStateProperty.resolveWith<Color>((states) {
            if (states.contains(WidgetState.hovered)) {
              return Colors.black;
            }
            return textColor ?? Colors.black;
          }),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              side: BorderSide(color: borderColor ?? Colors.transparent),
            ),
          ),
        ),

        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(fontWeight: fontWeight, fontSize: fontSize),
        ),
      ),
    );
  }
}
