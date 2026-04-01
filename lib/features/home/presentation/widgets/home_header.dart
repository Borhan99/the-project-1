import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.location_on, color: Color(0xFF0E1012)),
        SizedBox(width: 5),
        Text(
          "Seattle, USA",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Icon(Icons.keyboard_arrow_down),
      ],
    );
  }
}
