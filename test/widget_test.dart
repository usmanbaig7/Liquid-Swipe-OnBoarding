// Basic smoke test for the kids learning onboarding flow.

import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';

import 'package:liquid_swipe_app/main.dart';

void main() {
  testWidgets('Onboarding shows the first screen', (WidgetTester tester) async {
    // Use a realistic portrait phone surface (the onboarding flow targets
    // phones; the default 800x600 landscape window is too short for the
    // illustration).
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const KidsLearningApp());
    await tester.pumpAndSettle();

    // The first onboarding headline is visible on launch.
    expect(find.text('Learn while you play'), findsOneWidget);

    // The Get Started button only appears on the final screen, not the first.
    expect(find.text('Get Started'), findsNothing);
  });
}
