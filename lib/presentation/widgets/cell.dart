import 'package:flutter/material.dart';

class Cell extends StatelessWidget {
  final Color color;

  const Cell({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: Colors.black12),
      ),
    );
  }
}
