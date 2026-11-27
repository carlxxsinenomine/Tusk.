import 'package:flutter/material.dart';
import 'package:tusky/core/theme/theme.dart';
import 'package:tusky/features/add_task/presentation/widgets/input_textfield.dart';
import 'package:tusky/shared/widgets/button_component.dart';
import 'package:tusky/shared/widgets/header.dart';
import 'package:tusky/shared/widgets/small_header.dart';

class AddTaskScreen extends StatefulWidget {
  static const String path = "/add_task";
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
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
                  SmallHeader(label: "TITLE"),
                  const SizedBox(height: 4),
                  InputTextfield(hintText: "What needs to be done?",),
                  const SizedBox(height: 24),
                  SmallHeader(label: "DESCRIPTION"),
                  const SizedBox(height: 4),
                  InputTextfield(
                    minLines: 7,
                    maxLines: 8,
                    hintText: "Add a little context...",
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
