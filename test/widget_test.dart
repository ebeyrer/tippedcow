import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tipped_cow/main.dart';

void main() {
  testWidgets('App starts on the home screen with the photo picker button',
      (WidgetTester tester) async {
    // Building the app touches no native plugins: the gallery picker only
    // runs when the button is tapped, and Firebase is not started yet.
    await tester.pumpWidget(const TippedCowApp());

    expect(find.text('Tipped Cow'), findsOneWidget);
    expect(find.text('Welcome to Tipped Cow!'), findsOneWidget);
    expect(
        find.widgetWithIcon(FloatingActionButton, Icons.add), findsOneWidget);
  });
}
