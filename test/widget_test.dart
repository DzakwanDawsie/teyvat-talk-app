// Basic Flutter widget test for Genshin ChitChat

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:teyvat_talk_app/main.dart';

void main() {
  testWidgets('App loads and shows home screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Wait for any async operations
    await tester.pumpAndSettle();

    // Verify that the app title is displayed
    expect(find.text('Genshin ChitChat'), findsOneWidget);

    // Verify some key UI elements are present
    expect(find.byType(TextField), findsOneWidget); // Search field
    expect(find.byType(FloatingActionButton), findsOneWidget); // FAB
  });
}
