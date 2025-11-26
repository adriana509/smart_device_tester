import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_device_tester/widgets/led_widget.dart';

void main() {
  testWidgets('should display green when LED is on', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LEDWidget(isOn: true)));
    final icon = tester.widget<Icon>(find.byType(Icon));
    expect(icon.color, Colors.green);
  });

  testWidgets('should display grey when LED is off', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LEDWidget(isOn: false)));
    final icon = tester.widget<Icon>(find.byType(Icon));
    expect(icon.color, Colors.grey);
  });
}
