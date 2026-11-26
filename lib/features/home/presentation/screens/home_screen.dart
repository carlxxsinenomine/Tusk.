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
            const SizedBox(height: 18),
            GestureDetector(
              child: Container(
                margin: EdgeInsets.only(bottom: 14),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Plan the week",
                                style: TextStyle(
                                  fontFamily: "Inter",
                                  fontSize: 17,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const Text(
                                "Review your priorities and choose three things to focus on.",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Icon(Icons.arrow_forward_ios, size: 14),
                      ],
                    ),
                    Divider(thickness: 1, color: Colors.black),
                  ],
                ),
              ),
            ),
            GestureDetector(
              child: Container(
                margin: EdgeInsets.only(bottom: 14),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Plan the week",
                                style: TextStyle(
                                  fontFamily: "Inter",
                                  fontSize: 17,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const Text(
                                "Review your priorities and choose three things to focus on.",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Icon(Icons.arrow_forward_ios, size: 14),
                      ],
                    ),
                    Divider(thickness: 1, color: Colors.black),
                  ],
                ),
              ),
            ),
            GestureDetector(
              child: Container(
                margin: EdgeInsets.only(bottom: 14),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Plan the week",
                                style: TextStyle(
                                  fontFamily: "Inter",
                                  fontSize: 17,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const Text(
                                "Review your priorities and choose three things to focus on.",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Icon(Icons.arrow_forward_ios, size: 14),
                      ],
                    ),
                    Divider(thickness: 1, color: Colors.black),
                  ],
                ),
              ),
            ),

            // Add task button
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(28),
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
                        const Icon(Icons.add, color: Colors.white, size: 14),
                        const SizedBox(width: 5),
                        const Text(
                          "New task",
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14,),
                const Text(
                  "Keep it simple. Make it happen.",
                  style: TextStyle(fontSize: 11, color: Colors.black),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
