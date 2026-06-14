import 'package:flutter/material.dart';
import 'package:liquid_swipe/liquid_swipe.dart';

import 'dot_indicator.dart';
import 'onboarding_data.dart';
import 'onboarding_illustration.dart';
import 'onboarding_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final List<OnboardingPage> _pages = onboardingPages;
  final LiquidController _liquidController = LiquidController();

  int _currentPage = 0;

  bool get _isLastPage => _currentPage >= _pages.length - 1;

  @override
  Widget build(BuildContext context) {
    final int lastIndex = _pages.length - 1;

    return Scaffold(
      body: Stack(
        children: [
          LiquidSwipe(
            liquidController: _liquidController,
            enableLoop: false,
            waveType: WaveType.liquidReveal,
            positionSlideIcon: 0.5,
            fullTransitionValue: 800,
            slideIconWidget: _isLastPage
                ? const SizedBox.shrink()
                : const Icon(Icons.arrow_back_ios, color: Color.fromARGB(179, 0, 0, 0)),
            onPageChangeCallback: (index) {
              setState(() => _currentPage = index);
            },
            pages: [
              for (final OnboardingPage page in _pages)
                _OnboardingPageWidget(page: page),
            ],
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 48,
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DotIndicator(currentIndex: _currentPage, total: _pages.length),
                  const SizedBox(height: 24),
                  if (_isLastPage)
                    _GetStartedButton(color: _pages[lastIndex].backgroundColor),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingPageWidget extends StatelessWidget {
  final OnboardingPage page;

  const _OnboardingPageWidget({required this.page});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: page.backgroundColor,
      child: SafeArea(
        child: Column(
          
          children: [
            const Spacer(flex: 1),
            OnboardingIllustration(
              color: page.illustrationColor,
              imageData: page.imagePath,
            ),
            const Spacer(flex: 1),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    page.headline,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Color.fromARGB(255, 0, 0, 0),
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    page.subtext,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Color.fromARGB(179, 0, 0, 0),
                      fontSize: 16,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(flex: 2),
            const SizedBox(height: 120),
          ],
        ),
      ),
    );
  }
}

class _GetStartedButton extends StatelessWidget {
  final Color color;

  const _GetStartedButton({required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: () {
            debugPrint('Navigate to main app');
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 0, 0, 0),
            foregroundColor: color,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
            ),
          ),
          child: const Text(
            'Get Started',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,color: Colors.white),
          ),
        ),
      ),
    );
  }
}
