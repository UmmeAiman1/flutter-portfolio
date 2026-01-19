import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio/core/config/app_images.dart';
import 'package:portfolio/core/config/app_theme.dart';
import 'package:portfolio/core/utils/spacing.dart';
import 'package:portfolio/core/widgets/app_text.dart';

import '../../../core/utils/extension.dart';

class AboutSection extends StatelessWidget {
  AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.screenWidth < 900;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 30),
      child:
          isMobile
              ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _LeftText(),
                  const SizedBox(height: 24),
                  _ThreeCards(),
                  const SizedBox(height: 32),
                  _RightBigContainer(),
                ],
              )
              : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // left side (text + cards)
                  Expanded(
                    flex: 1,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _LeftText(),
                        const SizedBox(height: 24),
                        _ThreeCards(),
                      ],
                    ),
                  ),
                  const SizedBox(width: 60),
                  // right side big container
                  Expanded(flex: 1, child: _RightBigContainer()),
                ],
              ),
    );
  }
}

// example left text
Widget _LeftText() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      AppText(
        text: 'ABOUT ME',
        color: AppTheme.secondaryColor,
        fontWeight: FontWeight.normal,
      ),
      Text(
        'A Little About Me',
        style: TextStyle(
          fontSize: 28,

          color: Colors.white,
          fontFamily:
              GoogleFonts.poppins(fontWeight: FontWeight.w900).fontFamily,
        ),
      ),
      SizedBox(height: 16),
      AppText(
        text:
            "I started coding from curiosity, not a degree. Flutter became my creative toolkit.\nI design and develop apps that look beautiful and work fast. My passion is in the details, from the perfect shadow to a seamless animation.\nEvery project is a chance to make tech feel human again, creating experiences that are intuitive and delightful..",
        color: Colors.white70,
        softWrap: true,
        fontWeight: FontWeight.normal,
        height: 2.2,
      ),
    ],
  );
}

// example three cards
Widget _ThreeCards() {
  final List<String> icons = [
    Assets.imagesCode,
    Assets.imagesSparkle,
    Assets.imagesLightening,
  ];
  final Map<String, String> skillSet = {
    'Clean Code': 'Maintainable & Scalable',
    'Pixel Perfect': 'Attential to Details',
    'Fast & Smooth': 'Optimized Performance',
  };
  return Wrap(
    spacing: 16,
    runSpacing: 16,
    children: List.generate(
      3,
      (index) => Container(
        width: 220,
        height: 55,
        decoration: BoxDecoration(
          color: const Color.fromARGB(48, 95, 94, 94),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Color.fromARGB(48, 95, 94, 94)),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Container(
                height: 35,
                width: 35,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: const Color.fromARGB(55, 245, 168, 61),
                ),
                child: Image.asset(icons[index]),
              ),
              AppSpacing.horizontal(AppSpacing.sm),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: skillSet.keys.elementAt(index),
                    fontWeight: FontWeight.normal,
                    type: AppTextType.bodySmall,
                    color: AppTheme.primaryTextColor,
                  ),
                  AppText(
                    text: skillSet.values.elementAt(index),
                    fontWeight: FontWeight.normal,
                    type: AppTextType.bodyLabelSmall,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

// example right big container
Widget _RightBigContainer() {
  return Container(
    height: 450,
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(
      color: const Color.fromARGB(48, 95, 94, 94),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Color.fromARGB(48, 95, 94, 94)),
    ),
    child: Column(
      children: [
        Text(
          "Design",
          style: TextStyle(
         decorationColor: AppTheme.secondaryColor,
         color: AppTheme.secondaryColor,
            fontSize: 67,
            fontFamily:
                GoogleFonts.poppins(fontWeight: FontWeight.w500).fontFamily,
          ),
        ),
      ],
    ),
  );
}

