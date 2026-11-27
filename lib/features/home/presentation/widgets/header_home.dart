import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "less.",
              style: TextStyle(
                fontFamily: "Inter",
                fontWeight: FontWeight.w500,
                fontSize: 19,
              ),
            ),
            Text(
              "TASK MANAGER",
              style: TextStyle(
                fontFamily: "inter",
                fontSize: 9,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
          ],
        ),
        SizedBox(height: 24),
        Text(
          "Your tasks",
          style: TextStyle(
            fontFamily: "Inter",
            fontSize: 34,
            fontWeight: FontWeight.w500,
            letterSpacing: -1.3
          ),
        ),
        Text(
          "A little less on your mind.",
          style: TextStyle(fontFamily: "Inter", fontSize: 13),
        ),
      ],
    );
  }
}
