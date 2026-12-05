import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tusky/core/theme/theme.dart';
import 'package:tusky/features/home/presentation/view_models/task_detail_view_model.dart';
import 'package:tusky/shared/widgets/button_component.dart';
import 'package:tusky/shared/widgets/header.dart';
import 'package:tusky/shared/widgets/small_header.dart';

class ViewTaskScreen extends ConsumerWidget {
  static const String path = "/view_task";
  final String? taskID;
  const ViewTaskScreen({super.key, this.taskID});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(taskDetailViewModelProvider(taskID!));
    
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
                  SmallHeader(label: "TITLE"),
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
                  SmallHeader(label: "DESCRIPTION"),
                  const SizedBox(height: 8),
                  Text(
                    "Review your priorities and choose three things to focus on. Leave a little room for the unexpected. A lighter week starts with a little intention.",
                    style: TextStyle(fontSize: 17),
                  ),
                ],
              ),
            ),
            ButtonComponent(
              buttonColor: Colors.white,
              textColor: Colors.black,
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
