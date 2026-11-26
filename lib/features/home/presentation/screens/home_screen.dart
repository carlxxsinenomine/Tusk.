import 'package:flutter/material.dart';
import 'package:tusky/core/theme/theme.dart';
import 'package:tusky/features/add_task/presentation/screens/add_task_screen.dart';
import 'package:tusky/features/home/presentation/widgets/header_home.dart';
import 'package:tusky/features/home/presentation/widgets/item_card.dart';
import 'package:tusky/shared/widgets/button_component.dart';

class HomeScreen extends StatelessWidget {
  static const String path = '/home';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: ScreenLayout.screenPadding,
        child: Column(
          children: [
            // Header
            Header(),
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
            Expanded(
              child: ListView(children: [ItemCard(), ItemCard(), ItemCard()]),
            ),
            // Add task button
            ButtonComponent(
              onTap: () {
                Navigator.pushNamed(context, AddTaskScreen.path);
              },
              buttonLabel: "+ New Task",
              buttonDesc: "Keep it simple. Make it happen.",
            ),
          ],
        ),
      ),
    );
  }
}
