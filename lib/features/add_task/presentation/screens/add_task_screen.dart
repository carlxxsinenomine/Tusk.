import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:tusky/core/theme/theme.dart';
import 'package:tusky/features/add_task/presentation/widgets/input_textfield.dart';
import 'package:tusky/features/home/domain/entities/task_entity.dart';
import 'package:tusky/features/home/presentation/view_models/task_view_model.dart';
import 'package:tusky/shared/widgets/button_component.dart';
import 'package:tusky/shared/widgets/header.dart';
import 'package:tusky/shared/widgets/small_header.dart';
import 'package:uuid/uuid.dart';

class AddTaskScreen extends ConsumerStatefulWidget {
  static const String path = "/add_task";
  const AddTaskScreen({super.key});

  @override
  ConsumerState<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends ConsumerState<AddTaskScreen> {
  late final TextEditingController _title;
  late final TextEditingController _description;

  static const _uuid = Uuid();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _title = TextEditingController();
    _description = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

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
                  InputTextfield(
                    hintText: "What needs to be done?",
                    controller: _title,
                  ),
                  const SizedBox(height: 24),
                  SmallHeader(label: "DESCRIPTION"),
                  const SizedBox(height: 4),
                  InputTextfield(
                    minLines: 7,
                    maxLines: 8,
                    hintText: "Add a little context...",
                    controller: _description,
                  ),
                ],
              ),
            ),
            ButtonComponent(
              onTap: () async {
                await ref
                    .read(tasksViewModelProvider.notifier)
                    .save(
                      TaskEntity(
                        taskID: _uuid.v7(),
                        title: _title.text,
                        description: _description.text,
                        updatedAt: DateTime.now().toUtc(),
                      ),
                    );
                if (!context.mounted) return;
                context.pop<bool>(true);
              },
              buttonLabel: "Save task",
              buttonDesc: "Just a title and a description.",
            ),
          ],
        ),
      ),
    );
  }
}
