import 'package:flutter/material.dart';
import '../animations/staggered_animation.dart';
import '../constants/app_colors.dart';

class OnboardingCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final String brand;
  final Color backgroundColor;
  final bool isLastPage;

  const OnboardingCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.brand,
    this.backgroundColor = Colors.white,
    this.isLastPage = false,
  });

  @override
  State<OnboardingCard> createState() => _OnboardingCardState();
}

class _OnboardingCardState extends State<OnboardingCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late StaggeredAnimation _staggeredAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _staggeredAnimation = StaggeredAnimation(_controller);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: widget.backgroundColor,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Title with fade and slide animation
                Opacity(
                  opacity: _staggeredAnimation.titleOpacity.value,
                  child: Transform.translate(
                    offset: _staggeredAnimation.titleOffset.value,
                    child: Text(
                      widget.title,
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                        color: AppColors.textPrimary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                // Subtitle with fade and slide animation
                Opacity(
                  opacity: _staggeredAnimation.subtitleOpacity.value,
                  child: Transform.translate(
                    offset: _staggeredAnimation.subtitleOffset.value,
                    child: Text(
                      widget.subtitle,
                      style: const TextStyle(
                        fontSize: 18,
                        height: 1.5,
                        color: AppColors.textSecondary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                const SizedBox(height: 60),
                // Brand with fade and scale animation
                if (widget.brand.isNotEmpty)
                  Opacity(
                    opacity: _staggeredAnimation.brandOpacity.value,
                    child: Transform.scale(
                      scale: _staggeredAnimation.brandScale.value,
                      child: Text(
                        widget.brand,
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                          letterSpacing: 2.0,
                        ),
                      ),
                    ),
                  ),
                // Special animation for last page
                if (widget.isLastPage)
                  Opacity(
                    opacity: _staggeredAnimation.brandOpacity.value,
                    child: Transform.scale(
                      scale: _staggeredAnimation.brandScale.value,
                      child: const Text(
                        'LingoBreeze',
                        style: TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.w900,
                          color: AppColors.primary,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}