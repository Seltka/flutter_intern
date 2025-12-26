import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class PageIndicator extends StatefulWidget {
  final int currentPage;
  final int pageCount;
  final double dotSize;
  final double activeDotSize;
  final Color dotColor;
  final Color activeDotColor;
  final double spacing;

  const PageIndicator({
    super.key,
    required this.currentPage,
    required this.pageCount,
    this.dotSize = 8.0,
    this.activeDotSize = 12.0,
    this.dotColor = Colors.grey,
    this.activeDotColor = AppColors.primary,
    this.spacing = 12.0,
  });

  @override
  State<PageIndicator> createState() => _PageIndicatorState();
}

class _PageIndicatorState extends State<PageIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: widget.dotSize,
      end: widget.activeDotSize,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.elasticOut,
      ),
    );

    if (widget.currentPage == 0) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(covariant PageIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.currentPage != oldWidget.currentPage) {
      // Animate the active dot
      _controller.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        widget.pageCount,
        (index) {
          final isActive = index == widget.currentPage;
          return AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Container(
                margin: EdgeInsets.symmetric(horizontal: widget.spacing / 2),
                width: isActive ? _scaleAnimation.value : widget.dotSize,
                height: isActive ? _scaleAnimation.value : widget.dotSize,
                decoration: BoxDecoration(
                  color: isActive ? widget.activeDotColor : widget.dotColor,
                  shape: BoxShape.circle,
                ),
              );
            },
          );
        },
      ),
    );
  }
}