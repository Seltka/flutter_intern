import 'package:flutter/material.dart';
import '../widgets/onboarding_card.dart';
import '../widgets/animated_button.dart';
import '../widgets/page_indicator.dart';
import '../constants/app_texts.dart';
import 'language_selection_screen.dart';
import '../animations/custom_page_route.dart';
import '../constants/app_colors.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  late AnimationController _buttonController;
  late Animation<double> _buttonAnimation;

  final List<Map<String, String>> _pages = AppTexts.onboardingPages;

  @override
  void initState() {
    super.initState();
    _buttonController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _buttonAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _buttonController,
        curve: Curves.easeInOutBack,
      ),
    );

    // Start button animation when on last page
    _pageController.addListener(() {
      final page = _pageController.page?.round() ?? 0;
      if (page != _currentPage) {
        setState(() {
          _currentPage = page;
        });
        if (page == _pages.length - 1) {
          _buttonController.forward();
        } else {
          _buttonController.reverse();
        }
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _buttonController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );
    } else {
      _navigateToLanguageScreen();
    }
  }

  void _skipToEnd() {
    _pageController.animateToPage(
      _pages.length - 1,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutCubic,
    );
  }

  void _navigateToLanguageScreen() {
    Navigator.of(context).push(
      ScalePageRoute(
        page: const LanguageSelectionScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Skip Button (only show on first pages)
            if (_currentPage < _pages.length - 2)
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: TextButton(
                    onPressed: _skipToEnd,
                    child: const Text(
                      AppTexts.skip,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ),
            // Page View
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return OnboardingCard(
                    title: _pages[index]['title']!,
                    subtitle: _pages[index]['subtitle']!,
                    brand: _pages[index]['brand']!,
                    isLastPage: index == _pages.length - 1,
                  );
                },
              ),
            ),
            // Page Indicator
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24.0),
              child: PageIndicator(
                currentPage: _currentPage,
                pageCount: _pages.length,
              ),
            ),
            // Button Area
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 16.0,
              ),
              child: AnimatedBuilder(
                animation: _buttonAnimation,
                builder: (context, child) {
                  return Opacity(
                    opacity: _buttonAnimation.value.clamp(0.0, 1.0),
                    child: Transform.translate(
                      offset: Offset(
                          0, 50 * (1 - _buttonAnimation.value)), // Slide up
                      child: child,
                    ),
                  );
                },
                child: AnimatedButton(
                  text: _currentPage == _pages.length - 1
                      ? AppTexts.getStarted
                      : AppTexts.next,
                  onPressed: _nextPage,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}