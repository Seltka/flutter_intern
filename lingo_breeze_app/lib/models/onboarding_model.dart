import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class OnboardingItem {
  final String title;
  final String subtitle;
  final String brand;
  final String? imagePath;
  final Color backgroundColor;

  OnboardingItem({
    required this.title,
    required this.subtitle,
    required this.brand,
    this.imagePath,
    this.backgroundColor = AppColors.background,
  });
}