import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todoapp_riverpod/data/models/task.dart';
import 'package:todoapp_riverpod/provider/task/task_provider.dart';
import 'package:todoapp_riverpod/widgets/widgets.dart';

import '../utils/utils.dart';

class DisplayListOfTasks extends ConsumerStatefulWidget {
  const DisplayListOfTasks({
    super.key,
    required this.tasks,
    this.isCompletedTasks = false,
  });
  final List<Task> tasks;
  final bool isCompletedTasks;

  @override
  ConsumerState<DisplayListOfTasks> createState() => _DisplayListOfTaskState();
}

class _DisplayListOfTaskState extends ConsumerState<DisplayListOfTasks> {
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final deviceSize = MediaQuery.sizeOf(context);
    final String emptyTaskMessage = widget.isCompletedTasks
        ? 'There is no complted task yet'
        : 'There is no task todo!';
    return CommonContainer(
      height: widget.isCompletedTasks
          ? deviceSize.height * 0.25
          : deviceSize.height * 0.3,
      child: widget.tasks.isEmpty
          ? Center(
              child: Text(emptyTaskMessage, style: textTheme.headlineSmall),
            )
          : ListView.separated(
              itemCount: widget.tasks.length,
              padding: const EdgeInsets.only(left: 13, top: 10),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                final task = widget.tasks[index];
                return InkWell(
                  onLongPress: () async {
                    await AppAlerts.showDeleteAlertDialog(context, ref, task);
                  },
                  onTap: () async {
                    await showModalBottomSheet(
                      context: context,
                      builder: (context) {
                        return TaskDetails(task: task);
                      },
                    );
                  },
                  child: TaskTitle(
                    task: task,
                    onCompleted: (value) async {
                      await ref
                          .read(taskProvider.notifier)
                          .updateTask(task)
                          .then((value) {
                            AppAlerts.displaySnackBar(
                              context,
                              task.isCompleted
                                  ? 'Task incompleted'
                                  : 'Task completed',
                            );
                          });
                    },
                  ),
                );
              },
              separatorBuilder: (BuildContext context, int index) {
                return const Divider(thickness: 1.5);
              },
            ),
    );
  }
}
