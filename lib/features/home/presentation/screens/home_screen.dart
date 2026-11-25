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
                SizedBox(height: 24),
                Text(
                  "Your tasks",
                  style: TextStyle(
                    fontFamily: "Inter",
                    fontSize: 34,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  "A little less on your mind.",
                  style: TextStyle(fontFamily: "Inter", fontSize: 13),
                ),
              ],
            ),
            SizedBox(height: 34),
            // Notes section
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
            // Add task button
            InkWell(
              onTap: () {},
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
                    Icon(Icons.add, color: Colors.white, size: 14,),
                    SizedBox(width: 5,),
                    Text(
                      "New task",
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
