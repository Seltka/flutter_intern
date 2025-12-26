import 'package:flutter/material.dart';

class StaggeredAnimation {
  StaggeredAnimation(this.controller)
      : titleOpacity = Tween<double>(
          begin: 0.0,
          end: 1.0,
        ).animate(
          CurvedAnimation(
            parent: controller,
            curve: const Interval(0.0, 0.3, curve: Curves.easeIn),
          ),
        ),
        titleOffset = Tween<Offset>(
          begin: const Offset(0, 50),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: controller,
            curve: const Interval(0.1, 0.4, curve: Curves.easeOut),
          ),
        ),
        subtitleOpacity = Tween<double>(
          begin: 0.0,
          end: 1.0,
        ).animate(
          CurvedAnimation(
            parent: controller,
            curve: const Interval(0.3, 0.6, curve: Curves.easeIn),
          ),
        ),
        subtitleOffset = Tween<Offset>(
          begin: const Offset(0, 30),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: controller,
            curve: const Interval(0.4, 0.7, curve: Curves.easeOut),
          ),
        ),
        brandOpacity = Tween<double>(
          begin: 0.0,
          end: 1.0,
        ).animate(
          CurvedAnimation(
            parent: controller,
            curve: const Interval(0.6, 0.9, curve: Curves.easeIn),
          ),
        ),
        brandScale = Tween<double>(
          begin: 0.8,
          end: 1.0,
        ).animate(
          CurvedAnimation(
            parent: controller,
            curve: const Interval(0.7, 1.0, curve: Curves.elasticOut),
          ),
        );

  final AnimationController controller;
  final Animation<double> titleOpacity;
  final Animation<Offset> titleOffset;
  final Animation<double> subtitleOpacity;
  final Animation<Offset> subtitleOffset;
  final Animation<double> brandOpacity;
  final Animation<double> brandScale;
}