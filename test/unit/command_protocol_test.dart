import 'package:flutter_test/flutter_test.dart';
import 'package:smart_device_tester/command_protocol.dart';

void main() {
  late CommandProtocol protocol;

  setUp(() {
    protocol = CommandProtocol();
  });

  test('should create command correctly', () {
    final command = protocol.createCommand('TURN_ON', 10 as String);
    expect(command, 'TURN_ON:10');
  });

  test('should create command with string data', () {
    final command = protocol.createCommand('SET_MODE', 'AUTO');
    expect(command, 'SET_MODE:AUTO');
  });
}
