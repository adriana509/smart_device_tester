import 'package:flutter_test/flutter_test.dart';
import 'package:smart_device_tester/battery_monitor.dart';

void main() {
  late BatteryMonitor battery;

  setUp(() {
    battery = BatteryMonitor();
  });

  test('should be critical when level <= 10', () {
    expect(battery.isCritical(10), true);
    expect(battery.isCritical(5), true);
  });

  test('should not be critical when level > 10', () {
    expect(battery.isCritical(11), false);
    expect(battery.isCritical(50), false);
  });
}
