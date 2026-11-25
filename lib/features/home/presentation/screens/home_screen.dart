import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  static const String path = '/home';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        child: Column(
          children: [
            // Header
            Column(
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
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                Text("Your tasks"),
                Text("A little less on your mind."),
              ],
            ),
            // Notes section
            Column(
              children: [
                Row(
                  children: [
                    Text(
                      "YOUR TASKS",
                      style: TextStyle(
                        fontFamily: "Inter",
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    // Task count
                    Text("04"),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
