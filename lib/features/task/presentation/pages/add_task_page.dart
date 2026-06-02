import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/task.dart';
import '../providers/task_provider.dart';
import '../providers/task_state.dart';

class AddTaskPage extends ConsumerStatefulWidget {
  final Task? task;

  const AddTaskPage({
    super.key,
    this.task,
  });

  @override
  ConsumerState<AddTaskPage> createState() =>
      _AddTaskPageState();
}

class _AddTaskPageState
    extends ConsumerState<AddTaskPage> {

  final titleController =
  TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.task != null) {
      titleController.text =
          widget.task!.title;
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    super.dispose();
  }


  bool get isEdit =>
      widget.task != null;

  @override
  Widget build(BuildContext context) {

    final state =
    ref.watch(taskProvider);

    ref.listen<TaskState>(
      taskProvider,
          (previous, next) {

        if (next.isSuccess) {

          titleController.clear();

          ScaffoldMessenger.of(context)
              .showSnackBar(
            const SnackBar(
              content: Text(
                'Task Created Successfully',
              ),
            ),
          );

          Navigator.pop(context);
        }

        if (next.error != null) {
          ScaffoldMessenger.of(context)
              .showSnackBar(
            SnackBar(
              content: Text(
                next.error!,
              ),
            ),
          );
        }
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEdit
              ? 'Edit Task'
              : 'Add Task',
        ),
      ),
      body: Padding(
        padding:
        const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller:
              titleController,
              decoration:
              const InputDecoration(
                labelText:
                'Task Title',
                border:
                OutlineInputBorder(),
              ),
            ),

            const SizedBox(
              height: 24,
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed:
                state.isLoading
                    ? null
                    : () {
                  final title =
                  titleController.text.trim();

                  if (titleController
                      .text
                      .trim()
                      .isEmpty) {
                    return;
                  }
                  if (isEdit) {

                    ref
                        .read(
                      taskProvider.notifier,
                    )
                        .updateTask(
                      widget.task!.id,
                      title,
                      widget.task!.completed,
                    );

                  } else {

                    ref
                        .read(
                      taskProvider.notifier,
                    )
                        .createTask(
                      title,
                    );
                  }
                },
                child:
                state.isLoading
                    ? const SizedBox(
                  height: 20,
                  width: 20,
                  child:
                  CircularProgressIndicator(),
                )
                    : Text(
                  isEdit
                      ? 'Update Task'
                      : 'Create Task',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}