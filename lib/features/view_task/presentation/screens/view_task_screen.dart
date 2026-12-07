import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:tusky/core/theme/theme.dart';
import 'package:tusky/features/home/presentation/view_models/task_detail_state.dart';
import 'package:tusky/features/home/presentation/view_models/task_detail_view_model.dart';
import 'package:tusky/features/home/presentation/view_models/task_view_model.dart';
import 'package:tusky/shared/widgets/button_component.dart';
import 'package:tusky/shared/widgets/header.dart';
import 'package:tusky/shared/widgets/small_header.dart';

class ViewTaskScreen extends ConsumerWidget {
  static const String path = "/view_task";
  final String taskID;
  const ViewTaskScreen({super.key, required this.taskID});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(taskDetailViewModelProvider(taskID));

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
              child: state.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stackTrace) =>
                    const _ErrorView(message: "Something unexpected happened."),
                data: (value) => switch (value) {
                  TaskDetailError(:final failure) => _ErrorView(
                    message: failure.message,
                  ),
                  TaskDetailNotFound() => _ErrorView(
                    message: "Task not found.",
                  ),
                  TaskDetailLoaded(:final task) => ListView(
                    children: [
                      SmallHeader(label: "TITLE"),
                      const SizedBox(height: 8),
                      Text(
                        task.title,
                        style: TextStyle(
                          fontSize: 29,
                          letterSpacing: -.8,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Divider(
                        thickness: 1,
                        color: Colors.black,
                        height: 40,
                      ),
                      SmallHeader(label: "DESCRIPTION"),
                      const SizedBox(height: 8),
                      Text(task.description, style: TextStyle(fontSize: 17)),
                    ],
                  ),
                },
              ),
            ),
            ButtonComponent(
              buttonColor: Colors.black,
              textColor: Colors.white,
              buttonLabel: "Delete task",
              onTap: () async {
                await ref.read(tasksViewModelProvider.notifier).delete(taskID);
                Navigator.pop(context);
              },
            ),
            ButtonComponent(
              buttonColor: Colors.white,
              textColor: Colors.black,
              buttonLabel: "Back to tasks",
              buttonDesc: "Back to your lists, whenever you're ready",
              onTap: () {
                context.pop();
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  const _ErrorView({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(message));
  }
}
