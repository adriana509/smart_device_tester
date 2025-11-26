import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_device_tester/widgets/control_panel_widget.dart';

void main() {
  testWidgets('should show counter 0 initially', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ControlPanelWidget()));
    expect(find.text('0'), findsOneWidget);
  });

  testWidgets('should increment counter by 1 when FAB tapped', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ControlPanelWidget()));
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('should increment counter by 5 after 5 taps', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ControlPanelWidget()));
    final fab = find.byType(FloatingActionButton);
    for (int i = 0; i < 5; i++) {
      await tester.tap(fab);
    }
    await tester.pump();
    expect(find.text('5'), findsOneWidget);
  });
}
