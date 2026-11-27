import 'package:flutter/material.dart';

class SmallHeader extends StatelessWidget {
  final String? label;
  const SmallHeader({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label!,
      style: const TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        letterSpacing: 2,
      ),
    );
  }
}
