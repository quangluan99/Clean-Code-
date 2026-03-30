import 'package:flutter/material.dart';
import 'package:todoapp_riverpod/data/models/task.dart';

class TaskTitle extends StatelessWidget {
  const TaskTitle({super.key, required this.task, this.onCompleted});
  final Task task;
  final Function(bool?)? onCompleted;

  @override
  Widget build(BuildContext context) {
    final colorS = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final double iconOpacity = task.isCompleted ? 0.5 : 1;
    final double backGroundOpacity = task.isCompleted ? 0.2 : 0.5;
    final texttDecoration = task.isCompleted
        ? TextDecoration.lineThrough
        : TextDecoration.none;

    final fontWeight = task.isCompleted ? FontWeight.normal : FontWeight.bold;

    return Row(
      children: [
        Container(
          margin: const EdgeInsets.only(top: 10),
          padding: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(width: 1, color: task.category.color),
            color: task.category.color.withValues(alpha: backGroundOpacity),
          ),
          child: Center(
            child: Icon(
              task.category.icon,
              color: task.category.color.withValues(alpha: iconOpacity),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Column(
          children: [
            Text(
              task.title,
              style: textTheme.titleMedium?.copyWith(
                decoration: texttDecoration,
                fontSize: 20,
                fontWeight: fontWeight,
              ),
            ),
            Text(task.time),
          ],
        ),
        const Spacer(),
        Checkbox(value: task.isCompleted, onChanged: onCompleted, checkColor: colorS.surface,),
      ],
    );
  }
}
