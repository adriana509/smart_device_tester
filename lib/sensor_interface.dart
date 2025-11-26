abstract class SensorInterface { Future<int> readValue(); }
abstract class HumiditySensor { Future<double> readHumidity(); }
abstract class COxDetector { Future<int> readCOx(); }
abstract class LightDetector { Future<bool> isLightDetected(); }
