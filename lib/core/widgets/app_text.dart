import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../config/app_theme.dart';

enum AppTextType { heading, subheading, body, bodySmall, bodyLabelSmall }

class AppText extends StatelessWidget {
  final String text;
  final FontWeight fontWeight;
  final AppTextType type;
  final Color? color;
  final TextAlign? textAlign;
  final bool? softWrap; // optional
  final TextOverflow? overflow; // optional
  final int? maxLines; // optional
  final double? height;

  const AppText({
    super.key,
    required this.text,
    this.type = AppTextType.body,
    this.color,
    this.textAlign,
    this.softWrap,
    this.overflow,
    this.maxLines, required this.fontWeight, this.height,
  });

  @override
  Widget build(BuildContext context) {
    TextStyle style;

    switch (type) {
      case AppTextType.heading:
        style = AppTheme.headingStyle;
        break;
      case AppTextType.subheading:
        style = AppTheme.subheadingStyle;
        break;
      case AppTextType.body:
        style = AppTheme.bodyStyle;
        break;
      case AppTextType.bodySmall:
        style = AppTheme.bodySmall;
        break;
         case AppTextType.bodyLabelSmall:
        style = AppTheme.bodyLabelSmall;
        break;
    }

    return Text(
      text,
      textAlign: textAlign ?? TextAlign.start,
      style: style.copyWith(
        color: color ?? style.color,
        fontFamily: GoogleFonts.poppins(fontWeight: fontWeight).fontFamily,
        fontWeight: fontWeight, 
        height: height,
      ),
      softWrap: softWrap ?? true, // default true
      overflow: overflow ?? TextOverflow.visible, // default visible
      maxLines: maxLines, // optional maxLines
      
    );
    
  }
}
