import 'package:flutter/material.dart';

import '../data/models/models.dart';
import 'widgets.dart';

class TaskDetails extends StatelessWidget {
  const TaskDetails({super.key, required this.task});

  final Task task;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.all(30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleContainer(
            color: task.category.color.withValues(alpha: 0.3),
            child: Icon(task.category.icon, color: task.category.color),
          ),
          const SizedBox(width: 5),
          Text(
            task.title,
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          Text(task.time, style: textTheme.titleMedium),
          const SizedBox(height: 15),
          Visibility(
            visible: !task.isCompleted,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Task to be completed on '),
                Text(task.date),
                Icon(Icons.check_box, color: task.category.color),
              ],
            ),
          ),
          const SizedBox(height: 15),
          Divider(color: task.category.color, thickness: 1.5),
          const SizedBox(height: 15),
          Text(
            task.note.isEmpty
                ? 'There is no additional note for this task'
                : task.note,
            style: textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 15),
          Visibility(
            visible: task.isCompleted,
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Task Completed'),
                Icon(Icons.check_box, color: Colors.green),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
