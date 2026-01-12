import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather/main.dart';

void main() {
  testWidgets('Weather App UI Initial State Test', (WidgetTester tester) async {
    // 1. Build our app and trigger a frame.
    // Wrap with MaterialApp because WeatherScreen needs a Directionality/Theme context
    await tester.pumpWidget(
      const MaterialApp(
        home: WeatherScreen(), // Changed from WeatherApp to WeatherScreen
      ),
    );

    // 2. Verify that the search bar or a loading indicator exists.
    // We check for the TextField where the user enters the city name.
    expect(find.byType(TextField), findsOneWidget);

    // 3. Verify the Search icon exists.
    expect(find.byIcon(Icons.search), findsOneWidget);

    // 4. Verify that the "Counter" text (0) is NOT there anymore.
    expect(find.text('0'), findsNothing);
  });
}
