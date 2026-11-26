import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  final VoidCallback onTap;
  const Header({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: onTap,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    Icons.arrow_back_rounded,
                    weight: 1000,
                    size: 19,
                    color: Colors.black,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    "All tasks",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 24),
        Text(
          "New task",
          style: TextStyle(
            fontFamily: "Inter",
            fontSize: 34,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          "A clear thought. A simple next step.",
          style: TextStyle(
            fontFamily: "Inter",
            fontSize: 13,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}
