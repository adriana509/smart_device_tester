import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:smart_device_tester/iot_controller.dart';
import 'mock_sensor.dart';

void main() {
  late IotController controller;
  late MockSensor sensor;
  late MockHumiditySensor humidity;
  late MockCOxDetector cox;
  late MockLightDetector light;

  setUp(() {
    sensor = MockSensor();
    humidity = MockHumiditySensor();
    cox = MockCOxDetector();
    light = MockLightDetector();

    controller = IotController(
      sensor: sensor,
      humidity: humidity,
      cox: cox,
      light: light,
    );
  });

  test('should return value from sensor', () async {
    when(() => sensor.readValue()).thenAnswer((_) async => 42);
    final value = await controller.readSensorValue();
    expect(value, 42);
  });
}
