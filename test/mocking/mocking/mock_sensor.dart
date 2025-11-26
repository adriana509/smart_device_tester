import 'package:mocktail/mocktail.dart';
import 'package:smart_device_tester/sensor_interface.dart';

class MockSensor extends Mock implements SensorInterface {}
class MockHumiditySensor extends Mock implements HumiditySensor {}
class MockCOxDetector extends Mock implements COxDetector {}
class MockLightDetector extends Mock implements LightDetector {}
