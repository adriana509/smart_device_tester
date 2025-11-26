import 'package:flutter_test/flutter_test.dart';
import 'package:smart_device_tester/led_controller.dart';

void main() {
  late LEDController led;

  setUp(() {
    led = LEDController();
  });

  test('should turn LED on', () {
    led.turnOn();
    expect(led.isOn, true);
  });

  test('should turn LED off', () {
    led.turnOff();
    expect(led.isOn, false);
  });
}
