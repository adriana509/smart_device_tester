class CommandProtocol {
  String createCommand(String action, String data) {
    return '$action:$data';
  }
}
