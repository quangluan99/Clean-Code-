import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:todoapp_riverpod/config/routes/route_location.dart';
import 'package:todoapp_riverpod/provider/category_provider.dart';
import 'package:todoapp_riverpod/provider/provider.dart';
import 'package:todoapp_riverpod/provider/task/task_provider.dart';
import 'package:todoapp_riverpod/utils/utils.dart';
import 'package:todoapp_riverpod/widgets/widgets.dart';

import '../data/models/models.dart';

class CreateTaskScreen extends ConsumerStatefulWidget {
  static CreateTaskScreen builder(BuildContext context, GoRouterState state) =>
      const CreateTaskScreen();
  const CreateTaskScreen({super.key});

  @override
  ConsumerState<CreateTaskScreen> createState() => _CreateTaskScreenState();
}

class _CreateTaskScreenState extends ConsumerState<CreateTaskScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const DisplayWhiteText(text: 'Add New Task')),
      body: SafeArea(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,

          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              CommonTextField(
                hintText: 'Task Title',
                title: 'Task Title',
                readOnly: false,
                controller: _titleController,
              ),
              const SizedBox(height: 15),
              const SelectCategory(),
              const SizedBox(height: 15),
              const SelectDateTime(),
              const SizedBox(height: 15),

              CommonTextField(
                hintText: 'Notes',
                title: 'Notes',
                maxLines: 8,
                readOnly: false,
                controller: _noteController,
              ),
              const SizedBox(height: 60),

              ButtonContainer(text: 'Save', onTap: _createTask),
            ],
          ),
        ),
      ),
    );
  }

  void _createTask() async {
    final title = _titleController.text.trim();
    final note = _noteController.text.trim();
    final date = ref.watch(dateProvider);
    final time = ref.watch(timeProvider);
    final category = ref.watch(categoryProvider);

    if (title.isNotEmpty) {
      final task = Task(
        title: title,
        note: note,
        time: Helpers.timeToString(time),
        date: Helpers.dateFormatter(date),
        isCompleted: false,
        category: category,
      );

      return await ref.read(taskProvider.notifier).createTask(task).then((
        value,
      ) {
        context.go(RouteLocation.home);
        AppAlerts.displaySnackBar(context, 'Task created Successfully');
      });
    }

    AppAlerts.displaySnackBar(context, 'Task title cannot create by empty? ');
  }
}
