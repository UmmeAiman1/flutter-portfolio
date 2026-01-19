import 'dart:ui';
import 'package:flutter/material.dart';

import 'package:portfolio/core/config/app_theme.dart';
import 'package:portfolio/core/utils/extension.dart';
import 'package:portfolio/core/utils/spacing.dart';
import 'package:portfolio/features/public/home/widgets/floating_image.dart';

import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/section_wrapper.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    bool isMobile = context.screenWidth < 800;

    return SectionWrapper(
      sectionId: 'home',
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child:
            isMobile
                ? Column(
                  children: [
                    _textColumn(context, isMobile),
                    AppSpacing.vertical(AppSpacing.xl),
                    Padding(
                      padding: const EdgeInsets.only(right: 20),
                      child: FloatingImageColumn(isMobile: false),
                    ),
                  ],
                )
                : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 6, child: _textColumn(context, isMobile)),
                    AppSpacing.horizontal(50),
                    Expanded(
                      flex: 4,
                      child: FloatingImageColumn(isMobile: true),
                    ),
                  ],
                ),
      ),
    );
  }

  Widget _textColumn(BuildContext context, bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Glass effect container for "Available For Hire"
        ClipRRect(
          borderRadius: BorderRadius.circular(45),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              constraints: BoxConstraints(
                maxWidth: context.screenWidth * (isMobile ? 0.8 : 0.35),
              ),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(45),
                border: Border.all(
                  color: AppTheme.secondaryColor.withOpacity(0.3),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: context.screenWidth * 0.010,
                    height: context.screenHeight * 0.05,
                    decoration: BoxDecoration(
                      color: AppTheme.secondaryColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  AppSpacing.horizontal(AppSpacing.md),
                  Flexible(
                    child: AppText(
                      text: 'Available For Hire',
                      fontWeight: FontWeight.normal,
                      type: AppTextType.body,
                      color: AppTheme.secondaryColor,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        AppSpacing.vertical(AppSpacing.md),

        AppText(text: 'Hi, I am Umme Aiman 👋', type: AppTextType.bodySmall,   fontWeight: FontWeight.normal,),

        AppSpacing.vertical(AppSpacing.sm),

        AppText(
          text: 'I BUILD APPS THAT \nLOOKS AND FEEL RIGHT.',
          type: AppTextType.heading,
             fontWeight: FontWeight.w900,

        ),

        AppSpacing.vertical(AppSpacing.sm),

        AppText(
          text:
              'Creative UI, solid architecture, and smooth performance - all in one.',
          type: AppTextType.bodySmall,
             fontWeight: FontWeight.normal,
             softWrap: true,
        ),

        AppSpacing.vertical(AppSpacing.md),

        Row(
          children: [
            AppButton(
              text: 'See My Work ↓',
              textColor: AppTheme.primaryTextColor,
              onPressed: () {},
              backgroundColor: AppTheme.backgroundColor,
              borderRadius: 40,
              height: 40,
              width: 165,
              borderColor: const Color.fromARGB(62, 255, 255, 255),
            ),
            AppSpacing.horizontal(AppSpacing.sm),

            AppButton(
              text: "Let's Talk",
              textColor: AppTheme.backgroundColor,
              onPressed: () {},
              backgroundColor: AppTheme.secondaryColor,
              borderRadius: 40,
              height: 40,
              width: 140,
            ),
          ],
        ),

        AppSpacing.vertical(AppSpacing.md),
        Divider(
          color: const Color.fromARGB(68, 158, 158, 158),
          endIndent: isMobile ? 10 : 40,
        ),
        Row(
          spacing: AppSpacing.md,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: '1.5',
                  type: AppTextType.subheading,
                  color: AppTheme.secondaryColor,
                  fontWeight: FontWeight.normal,
                ),
                AppText(
                  text: 'Years Exp.',
                  type: AppTextType.body,
                  fontWeight: FontWeight.normal,
                ),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: '5+',
                  type: AppTextType.subheading,
                  color: AppTheme.secondaryColor,
                  fontWeight: FontWeight.normal,
                ),
                AppText(
                  text: 'Projects',
                  type: AppTextType.body,
                  fontWeight: FontWeight.normal,
                ),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: '100%',
                  type: AppTextType.subheading,
                  color: AppTheme.secondaryColor,
                  fontWeight: FontWeight.normal,
                ),
                AppText(
                  text: 'Satisfaction',
                  type: AppTextType.body,
                  fontWeight: FontWeight.normal,
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
