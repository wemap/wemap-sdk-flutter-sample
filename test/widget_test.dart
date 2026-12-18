import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:wemap_sdk_flutter_sample/main.dart';

void main() {
  testWidgets('Home page shows the button that opens the map', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));

    expect(find.widgetWithText(ElevatedButton, 'Go Map'), findsOneWidget);
  });
}
