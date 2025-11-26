class CommandProtocol {
  String createCommand(String action, Object data) {
    // Convertimos cualquier tipo a String para evitar errores
    return '$action:${data.toString()}';
  }
}
