import 'package:flutter_test/flutter_test.dart';
import 'package:smart_device_tester/command_protocol.dart';

void main() {
  late CommandProtocol command;

  setUp(() {
    command = CommandProtocol();
  });

  test('should create command correctly with int', () {
    expect(command.createCommand('LED', 1), 'LED:1');
  });

  test('should create command correctly with string', () {
    expect(command.createCommand('LED', 'ON'), 'LED:ON');
  });
}
