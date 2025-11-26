import 'package:flutter_test/flutter_test.dart';
import 'package:smart_device_tester/log_buffer.dart';

void main() {
  late LogBuffer buffer;

  setUp(() {
    buffer = LogBuffer();
  });

  test('should store logs up to 5 entries', () {
    for (int i = 1; i <= 7; i++) {
      buffer.add('Log $i');
    }
    final logs = buffer.getLogs();
    expect(logs.length, 5);
    expect(logs.first, 'Log 3'); // Las dos primeras se descartan
    expect(logs.last, 'Log 7');
  });

  test('should return empty list when no logs', () {
    expect(buffer.getLogs(), []);
  });
}
