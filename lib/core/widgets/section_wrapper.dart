import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:portfolio/core/utils/extension.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../features/public/home/providers/section_visibility_provider.dart';


class SectionWrapper extends ConsumerWidget {
  final Widget child;
  final EdgeInsets? padding;
  final double maxWidth;
  final String sectionId; // unique id for this section

  const SectionWrapper({
    super.key,
    required this.child,
    required this.sectionId,
    this.padding,
    this.maxWidth = 1200,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch Riverpod state: whether this section is visible
    final isVisible = ref.watch(sectionVisibleProvider(sectionId));

    // Responsive width: maxWidth for desktop, full width for smaller screens
    double containerWidth =
        context.screenWidth < maxWidth ? context.screenWidth : maxWidth;

    return VisibilityDetector(
      key: Key(sectionId),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.1) {
          // Mark section as visible
          ref.read(sectionVisibleProvider(sectionId).notifier).state = true;
        }
      },
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 700),
        opacity: isVisible ? 1 : 0,
        curve: Curves.easeOut,
        child: Transform.translate(
          offset: isVisible ? Offset.zero : const Offset(0, 20),
          child: Center(
            child: Container(
              width: containerWidth,
              padding:
                  padding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
