import 'package:flutter/material.dart';

class SettingsWidget extends StatelessWidget {

  const SettingsWidget ({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "Настройки:",
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Text("Уведомления"),
      ],
    );
  }
}