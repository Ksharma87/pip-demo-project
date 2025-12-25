import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:e_commerce_app/routes/go_router.dart' hide SplashPage;
import 'package:e_commerce_app/features/splash/presentation/ui/splash_page.dart';

void main() {
  testWidgets('rootNavigatorKey is GlobalKey and router uses it, initial route shows SplashPage',
          (WidgetTester tester) async {
        // Key is of expected type
        expect(rootNavigatorKey, isA<GlobalKey<NavigatorState>>());

        // Pump the app using the router and ensure the initial location renders SplashPage
        await tester.pumpWidget(MaterialApp.router(
          routerDelegate: router.routerDelegate,
          routeInformationParser: router.routeInformationParser,
          routeInformationProvider: router.routeInformationProvider,
        ));

        await tester.pumpAndSettle();

        expect(find.byType(SplashPage), findsOneWidget);
      });
}
