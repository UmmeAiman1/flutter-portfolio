import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio/core/utils/extension.dart';
import 'package:portfolio/core/widgets/app_button.dart';

import '../../../../core/config/app_theme.dart';

import '../../../../core/widgets/app_text.dart';

class Header extends ConsumerWidget {
  const Header({super.key});

  final List<String> menuItems = const ['About', 'Services', 'Work', 'Contact'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    bool isMobile = context.screenWidth < 800;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 70, vertical: 25),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(45), // rounded corners
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15), // blur
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05), // glass transparency
              borderRadius: BorderRadius.circular(45),
              border: Border.all(
                color: Colors.white.withOpacity(0.2), // subtle border
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
            child: isMobile ? _mobileHeader(context) : _desktopHeader(context),
          ),
        ),
      ),
    );
  }

  Widget _desktopHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'umme',
                style: AppTheme.buttonTextStyle.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontFamily:
                      GoogleFonts.poppins(
                        fontWeight: FontWeight.w900,
                      ).fontFamily,
                ),
              ),
              TextSpan(
                text: '.',
                style: AppTheme.buttonTextStyle.copyWith(
                  color: AppTheme.secondaryColor,
                  fontWeight: FontWeight.w900,
                  fontFamily:
                      GoogleFonts.poppins(
                        fontWeight: FontWeight.w900,
                      ).fontFamily,
                ),
              ),
            ],
          ),
        ),

        Row(
          children: [
            for (var item in menuItems)
              TextButton(
                onPressed: () {
                  // scroll logic handled in HomePage with GlobalKeys
                },
                child: AppText(
                  text: item,
                  type: AppTextType.bodySmall,
                  color: Colors.white,
                  fontWeight: FontWeight.normal,
                ),
              ),
            AppButton(
              text: 'Hire Me',
              
              onPressed: () {},
              backgroundColor: AppTheme.secondaryColor,
              textColor: AppTheme.backgroundColor,
              height: 40,
              width: 105,
              borderRadius: 45,
            ),
          ],
        ),
      ],
    );
  }

  Widget _mobileHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'umme',
                style: AppTheme.subheadingStyle.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontFamily:
                      GoogleFonts.poppins(
                        fontWeight: FontWeight.w900,
                      ).fontFamily,
                ),
              ),
              TextSpan(
                text: '.',
                style: AppTheme.headingStyle.copyWith(
                  color: AppTheme.secondaryColor,
                   fontFamily:
                      GoogleFonts.poppins(
                        fontWeight: FontWeight.w900,
                      ).fontFamily,
                ),
              ),
            ],
          ),
        ),
        Builder(
          builder:
              (context) => IconButton(
                icon: const Icon(Icons.menu, color: Colors.white),
                onPressed: () => Scaffold.of(context).openEndDrawer(),
              ),
        ),
      ],
    );
  }
}
