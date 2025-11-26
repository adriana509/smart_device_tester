import 'sensor_interface.dart';

class IotController {
  final SensorInterface sensor;
  final HumiditySensor humidity;
  final COxDetector cox;
  final LightDetector light;
  bool isLoading = false;

  IotController({
    required this.sensor,
    required this.humidity,
    required this.cox,
    required this.light,
  });

  Future<int> readSensorValue() async {
    isLoading = true;
    final value = await sensor.readValue();
    isLoading = false;
    return value;
  }
}
