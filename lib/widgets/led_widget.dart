import 'package:flutter/material.dart';

class LEDWidget extends StatelessWidget {
  final bool isOn;

  const LEDWidget({Key? key, required this.isOn}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Icon(
      Icons.lightbulb,
      color: isOn ? Colors.green : Colors.grey,
      size: 50,
    );
  }
}
