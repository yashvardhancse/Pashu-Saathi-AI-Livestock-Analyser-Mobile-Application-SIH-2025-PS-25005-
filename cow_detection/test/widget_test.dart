// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cow_detection/main.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CowDetectionApp());

    // Verify that the app title is displayed
    expect(find.text('Pashu Saathi'), findsOneWidget);
    
    // Verify that the subtitle is displayed
    expect(find.text('Snap a photo to classify animal type.'), findsOneWidget);
  });
}
