import 'package:flutter/material.dart';
import '../widgets/animated_button.dart';
import '../widgets/language_card.dart';
import '../constants/app_texts.dart';
import '../constants/app_colors.dart';

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  State<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _titleController;
  late Animation<double> _titleAnimation;
  late Animation<Offset> _titleOffset;

  String? _selectedLanguage;
  bool _isLoading = false;

  final List<Map<String, String>> _languages = [
    {'code': 'en', 'name': 'English', 'native': 'English'},
    {'code': 'ur', 'name': 'اردو', 'native': 'Urdu'},
    {'code': 'ar', 'name': 'العربية', 'native': 'Arabic'},
    {'code': 'es', 'name': 'Español', 'native': 'Spanish'},
    {'code': 'fr', 'name': 'Français', 'native': 'French'},
    {'code': 'de', 'name': 'Deutsch', 'native': 'German'},
  ];

  @override
  void initState() {
    super.initState();
    _titleController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _titleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _titleController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeInOut),
      ),
    );
    _titleOffset = Tween<Offset>(
      begin: const Offset(0, -30),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _titleController,
        curve: const Interval(0.3, 0.8, curve: Curves.easeOut),
      ),
    );

    _titleController.forward();
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _selectLanguage(String languageCode) {
    setState(() {
      _selectedLanguage = languageCode;
    });
  }

  void _continuePressed() async {
    if (_selectedLanguage == null) return;

    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isLoading = false;
    });

    // Navigate to next screen
    // TODO: Implement next screen navigation
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              // Animated Title
              AnimatedBuilder(
                animation: _titleController,
                builder: (context, child) {
                  return Opacity(
                    opacity: _titleAnimation.value,
                    child: Transform.translate(
                      offset: _titleOffset.value,
                      child: child,
                    ),
                  );
                },
                child: const Text(
                  AppTexts.selectLanguage,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              AnimatedBuilder(
                animation: _titleController,
                builder: (context, child) {
                  return Opacity(
                    opacity: _titleAnimation.value,
                    child: child,
                  );
                },
                child: const Text(
                  'Choose your preferred language to continue',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              // Language Grid
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.2,
                  ),
                  itemCount: _languages.length,
                  itemBuilder: (context, index) {
                    final language = _languages[index];
                    return LanguageCard(
                      language: language['name']!,
                      nativeName: language['native']!,
                      isSelected: _selectedLanguage == language['code'],
                      onTap: () => _selectLanguage(language['code']!),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              // Continue Button
              AnimatedButton(
                text: AppTexts.continueText,
                onPressed: _continuePressed,
                isEnabled: _selectedLanguage != null,
                isLoading: _isLoading,
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}