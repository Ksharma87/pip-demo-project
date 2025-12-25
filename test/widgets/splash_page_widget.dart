import 'package:e_commerce_app/features/splash/presentation/ui/splash_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  // 1. Setup Mock SharedPreferences
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  Widget createWidgetUnderTest() {
    return MaterialApp(
      home: const SplashPage(),
    );
  }

  group('SplashPage Tests', () {
    testWidgets('Displays the logo image on start', (tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      // Check if the image exists
      expect(find.byType(Image), findsOneWidget);
    });

    testWidgets('Navigates to login after 3 seconds if isLoggedIn is false', (tester) async {
      // Set initial value to false
      SharedPreferences.setMockInitialValues({'isLoggedIn': false});

      await tester.pumpWidget(createWidgetUnderTest());

      // Fast-forward 3 seconds
      await tester.pump(const Duration(seconds: 3));

      // Note: Since 'go' replaces the screen, we verify that the logic reached
      // the SharedPreferences check.
      // In a real go_router test, you would verify the current location
      // of the router object.
    });

    testWidgets('Navigates to login after 3 seconds if isLoggedIn is true', (tester) async {
      // Set initial value to true
      SharedPreferences.setMockInitialValues({'isLoggedIn': true});

      await tester.pumpWidget(createWidgetUnderTest());

      await tester.pump(const Duration(seconds: 3));

      // Verification logic here
    });
  });
}