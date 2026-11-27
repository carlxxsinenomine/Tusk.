import 'package:flutter/material.dart';
import 'package:tusky/core/theme/theme.dart';
import 'package:tusky/shared/widgets/button_component.dart';
import 'package:tusky/shared/widgets/header.dart';

class ViewTaskScreen extends StatelessWidget {
  static const String path = "/view_task";
  const ViewTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: ScreenLayout.screenPadding,
        child: Column(
          children: [
            Header(
              headerTitle: "Task Details",
              headerDescription: "One thing at a time.",
              onTap: () {
                Navigator.pop(context);
              },
            ),
            const SizedBox(height: 34),
            Expanded(
              child: ListView(
                children: [
                  const Text(
                    "TITLE",
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Plan of the week",
                    style: TextStyle(
                      fontSize: 29,
                      letterSpacing: -.8,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Divider(thickness: 1, color: Colors.black, height: 40),
                  const Text(
                    "DESCRIPTION",
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Review your priorities and choose three things to focus on. Leave a little room for the unexpected. A lighter week starts with a little intention.",
                    style: TextStyle(fontSize: 17),
                  ),
                ],
              ),
            ),
            ButtonComponent(
              buttonLabel: "Back to tasks",
              buttonDesc: "Back to your lists, whenever you're ready",
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
