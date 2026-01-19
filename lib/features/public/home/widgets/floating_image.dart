import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:portfolio/core/widgets/app_text.dart';
import '../../../../core/config/app_images.dart';
import '../../../../core/config/app_theme.dart';
import '../../../../core/utils/extension.dart';

class FloatingImageColumn extends ConsumerStatefulWidget {
  final bool isMobile;
  const FloatingImageColumn({super.key, required this.isMobile});

  @override
  ConsumerState<FloatingImageColumn> createState() =>
      _FloatingImageColumnState();
}

class _FloatingImageColumnState extends ConsumerState<FloatingImageColumn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _animation = Tween<double>(
      begin: -10,
      end: 10,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double size =
        widget.isMobile
            ? (context.screenWidth * 0.40).clamp(150.0, 250.0)
            : (context.screenWidth * 0.25).clamp(250.0, 350.0);

    final double outline1 = size * 1.1;
    final double outline2 = size * 1.3;

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _animation.value),
          child: child,
        );
      },
      child: Align(
        alignment: widget.isMobile ? Alignment.center : Alignment.centerRight,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Outer circle 2
            Container(
              width: outline2,
              height: outline2,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppTheme.secondaryColor.withOpacity(0.2),
                  width: 2,
                ),
              ),
            ),
            // Outer circle 1
            Container(
              width: outline1,
              height: outline1,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppTheme.secondaryColor.withOpacity(0.2),
                  width: 2,
                ),
              ),
            ),
            // Main profile image
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(70, 245, 168, 61),
                    blurRadius: 80,
                    spreadRadius: 20,
                    offset: const Offset(0, 0),
                  ),
                ],
              ),
              child: Container(
                width: size,
                height: size,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage(Assets.imagesAvatar),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            Positioned(
              top: widget.isMobile ? size * 0.8 : size * 4,
              right: widget.isMobile ? size * 0.0 : size * 0.45,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth:
                      widget.isMobile
                          ? context.screenWidth * 0.6
                          : context.screenWidth * 0.25,
                  minWidth: 120,
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.backgroundColor,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: const Color.fromARGB(61, 255, 255, 255),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: 'Mobile App Developer',
                        type: AppTextType.body,
                        fontWeight: FontWeight.normal,
                      ),
                      AppText(text: 'Specialist', type: AppTextType.bodySmall, fontWeight: FontWeight.normal),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
