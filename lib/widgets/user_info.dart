import 'package:flutter/material.dart';

class UserInfoWidget extends StatelessWidget {

  const UserInfoWidget ({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Поляков Алексей Михайлович"),
        Text("ИКБО-12-22"),
      ],
    );
  }
}