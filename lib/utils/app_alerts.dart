import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:todoapp_riverpod/provider/task/task_provider.dart';

import '../data/models/models.dart';

class AppAlerts {
  AppAlerts._();

  static void displaySnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            color: Theme.of(context).colorScheme.surface,
          ),
        ),

        backgroundColor: Theme.of(context).colorScheme.primary,
        duration: const Duration(milliseconds: 1800),
      ),
    );
  }

  static Future<void> showDeleteAlertDialog(
    BuildContext context,
    WidgetRef ref,
    Task task,
  ) async {
    Widget cancelButton = TextButton(
      onPressed: () {
        context.pop();
      },
      child: const Text('No'),
    );
    Widget deletedButton = TextButton(
      onPressed: () async {
        await ref.read(taskProvider.notifier).deleteTask(task).then((value) {
          context.pop();
          AppAlerts.displaySnackBar(context, 'Task delete successfully');
        });
      },
      child: const Text('Yes'),
    );
    AlertDialog alert = AlertDialog(
      title: const Text('Are you sure want to delete this task?'),
      actions: [deletedButton, cancelButton],
    );
    await showDialog(context: context, builder: (context) => alert);
  }
}
