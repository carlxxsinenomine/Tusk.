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
            Expanded(child: ListView()),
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
