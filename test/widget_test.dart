import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_village/splash_screen.dart'; // Make sure this path is correct

// Import your app (adjust path if needed)
// import '../lib/main.dart'; // or '../main.dart' depending on your project layout

void main() {
  testWidgets(
    'Splash Screen is displayed and navigates to Login Screen instantly (test)',
    (WidgetTester tester) async {
      // Build a MaterialApp that uses SplashScreen with zero delay for test
      await tester.pumpWidget(
        const MaterialApp(home: SplashScreen(delay: Duration.zero)),
      );

      // Verify splash screen texts
      expect(find.text('My Village App'), findsOneWidget);
      expect(
        find.text('Connecting Villagers, Empowering Communities'),
        findsOneWidget,
      );

      // Because we passed Duration.zero, pump and settle will process the navigation immediately
      await tester.pumpAndSettle();

      // Verify navigation to Login Screen
      expect(find.text('LOGIN'), findsOneWidget);

      // Ensure splash screen is gone
      expect(find.text('My Village App'), findsNothing);
    },
  );
}
