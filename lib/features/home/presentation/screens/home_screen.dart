import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:tusky/core/theme/theme.dart';
import 'package:tusky/features/add_task/presentation/screens/add_task_screen.dart';
import 'package:tusky/features/home/presentation/view_models/task_state.dart';
import 'package:tusky/features/home/presentation/view_models/task_view_model.dart';
import 'package:tusky/features/home/presentation/widgets/header_home.dart';
import 'package:tusky/features/home/presentation/widgets/item_card.dart';
import 'package:tusky/shared/widgets/button_component.dart';

class HomeScreen extends ConsumerWidget {
  static const String path = '/home';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(tasksViewModelProvider);
    void retry() => ref.read(tasksViewModelProvider.notifier).refresh();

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
            state.when(
              skipLoadingOnRefresh: false,
              skipLoadingOnReload: false,
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) => _ErrorView(
                message: "Something unexpected went wrong.",
                onRetry: retry,
              ),
              data: (value) => switch (value) {
                TasksError(:final failure) => _ErrorView(
                  message: failure.message,
                  onRetry: retry,
                ),
                TasksLoaded(:final tasks) => Expanded(
                  child: tasks.isEmpty
                      ? Center(child: Text("No task yet"))
                      : ListView.builder(
                          itemCount: tasks.length,
                          itemBuilder: (context, index) {
                            final task = tasks[index];
                            return ItemCard(
                              title: task.title,
                              description: task.description,
                              onTap: () {
                                context.pushNamed<void>(
                                  'view_task',
                                  pathParameters: {'taskID': task.taskID},
                                );
                              },
                            );
                          },
                        ),
                ),
              },
            ),
            // Add task button
            ButtonComponent(
              onTap: () async {
                final result = await context.pushNamed<bool>("add_task");
                if (!context.mounted) return;
                if (result == true) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text("Task saved")));
                }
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

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorView({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, textAlign: TextAlign.center),
          TextButton(onPressed: onRetry, child: const Text("Retry")),
        ],
      ),
    );
  }
}
