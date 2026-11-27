import 'package:flutter/material.dart';
import 'package:tusky/core/theme/theme.dart';
import 'package:tusky/shared/widgets/button_component.dart';
import 'package:tusky/shared/widgets/header.dart';

class AddTaskScreen extends StatelessWidget {
  static const String path = "/add_task";
  const AddTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: ScreenLayout.screenPadding,
        child: Column(
          children: [
            Header(
              headerTitle: "New Task",
              headerDescription: "A clear thought. A simple next step",
              onTap: () {
                Navigator.pop(context);
              },
            ),
            const SizedBox(height: 34),
            Expanded(
              child: ListView(
                children: [
                  Text(
                    "TITLE",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  TextField(
                    style: TextStyle(fontSize: 15),
                    decoration: InputDecoration(
                      hintStyle: TextStyle(fontSize: 15),
                      hintText: "What needs to be done?",
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    "DESCRIPTION",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  TextField(
                    minLines: 7,
                    maxLines: 8,
                    style: TextStyle(fontSize: 15),
                    decoration: InputDecoration(
                      hintStyle: TextStyle(fontSize: 15),
                      hintText: "Add a little context...",
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ButtonComponent(
              onTap: () {},
              buttonLabel: "Save task",
              buttonDesc: "Just a title and a description.",
            ),
          ],
        ),
      ),
    );
  }
}
