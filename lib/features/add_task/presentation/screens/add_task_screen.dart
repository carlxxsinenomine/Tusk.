import 'package:flutter/material.dart';
import 'package:tusky/core/theme/theme.dart';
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
              onTap: () {
                Navigator.pop(context);
              },
            ),
            SizedBox(height: 34),
          ],
        ),
      ),
    );
  }
}
