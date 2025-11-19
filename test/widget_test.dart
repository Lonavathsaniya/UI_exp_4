import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:exp_4/main.dart';  // <-- CHANGE THIS

void main() {

  group("Experiment 4 Navigation Tests", () {

    testWidgets("App loads first screen", (tester) async {
      await tester.pumpWidget(Experiment4());

      expect(find.byType(ElevatedButton), findsOneWidget);
      expect(find.text("Go to Screen 2"), findsOneWidget);
    });

    testWidgets("Navigation to next screen works", (tester) async {
      await tester.pumpWidget(Experiment4());

      // Tap button
      await tester.tap(find.text("Go to Screen 2"));
      await tester.pumpAndSettle(); // Wait for navigation

      expect(find.text("Screen 2"), findsOneWidget);
    });

    testWidgets("Named route navigation works", (tester) async {
      await tester.pumpWidget(MaterialApp(
        initialRoute: '/',
        routes: {
          '/': (_) => ScreenOne(),
          '/screen2': (_) => ScreenTwo(),
        },
      ));

      // Tap button
      await tester.tap(find.text("Go to Screen 2"));
      await tester.pumpAndSettle();

      expect(find.text("Screen 2"), findsOneWidget);
    });

  });
}
