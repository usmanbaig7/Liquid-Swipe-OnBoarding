import 'package:flutter/material.dart';

import 'onboarding_page.dart';

const List<OnboardingPage> onboardingPages = [
  OnboardingPage(
    backgroundColor: Color(0xFFFFF186), 
    illustrationColor: Color.fromARGB(255, 0, 0, 0), 
    imagePath: 'assets/images/1.png',
    headline: 'Learn while you play',
    subtext:
        'Fun games and colorful stories make every lesson an adventure.',
  ),
  OnboardingPage(
    backgroundColor: Color(0xFF6EFF70), 
    illustrationColor: Color.fromARGB(255, 6, 25, 23), 
    imagePath: 'assets/images/2.png',
    headline: 'Discover new things',
    subtext:
        'Explore letters, numbers, and shapes that spark curious minds.',
  ),
  OnboardingPage(
    backgroundColor: Color(0xFFFFAF6E), 
    illustrationColor: Color.fromARGB(255, 0, 0, 0), 
    imagePath: 'assets/images/3.png',
    headline: 'Let your ideas fly',
    subtext:
        'Creativity and imagination are the wings that take learning to new heights.',
  ),
   OnboardingPage(
    backgroundColor: Color(0xFF7EFFE5), 
    illustrationColor: Color.fromARGB(255, 0, 0, 0), 
    imagePath: 'assets/images/4.png',
    headline: 'Ready to start learning?',
    subtext:
        'Join thousands of kids already growing smarter and having fun every day.',
  ),
];
