import 'package:flutter/material.dart';

class ButtonComponent extends StatelessWidget {
  final String buttonLabel;
  final String buttonDesc;
  final VoidCallback onTap;
  const ButtonComponent({
    super.key,
    required this.buttonLabel,
    required this.buttonDesc,
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(28),
          onTap: onTap,
          child: Ink(
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(28),
            ),
            height: 56,
            width: double.infinity,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "$buttonLabel",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          "$buttonDesc",
          style: TextStyle(fontSize: 11, color: Colors.black),
        ),
        const SizedBox(height: 14),
      ],
    );
  }
}
