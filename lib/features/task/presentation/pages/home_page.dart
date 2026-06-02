import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection.dart';
import '../../../auth/presentation/pages/onboarding_page.dart';
import '../../../auth/presentation/providers/session_manager.dart';
import '../providers/task_provider.dart';
import 'add_task_page.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState
    extends ConsumerState<HomePage> {


  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(taskProvider.notifier).getTasks();
    });
  }

  Future<void> logout() async {
    await sl<SessionManager>().clearSession();

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const OnboardingPage(),
      ),
    );

  }
  
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(taskProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Home',
        ),
        actions: [
          IconButton(
            onPressed: logout,
            icon: const Icon(
              Icons.logout,
            ),
          ),
        ],
      ),
      floatingActionButton:
      FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
              const AddTaskPage(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
      body:  RefreshIndicator(
        onRefresh: () async {

          await ref
              .read(taskProvider.notifier)
              .getTasks();
        },
        child: state.tasks.isEmpty
            ? const Center(
          child: Text(
            'No Tasks Yet',
          ),
        )
            : ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: state.tasks.length,
          itemBuilder: (context, index) {

            final task = state.tasks[index];

            return Card(
              child: ListTile(
                leading: Checkbox(
                  value: task.completed,
                  onChanged: (value) {
                    ref.read(taskProvider.notifier)
                        .updateTask(
                      task.id,
                      task.title,
                      value ?? false,
                    );
                  },
                ),
                title: Text(task.title),
                trailing: Row(
                  mainAxisSize:
                  MainAxisSize.min,
                  children: [

                    IconButton(
                      icon: const Icon(
                        Icons.edit,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                             AddTaskPage(task:task ,),
                          ),
                        );
                      },
                    ),

                    IconButton(
                      icon: const Icon(
                        Icons.delete,
                      ),
                      onPressed: () {
                        ref.read(
                          taskProvider.notifier,
                        ).deleteTask(
                          task.id,
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}