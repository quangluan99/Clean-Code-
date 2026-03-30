import 'package:flutter_riverpod/legacy.dart';
import 'package:todoapp_riverpod/provider/task/task.dart';
import '../../data/repositories/repositories.dart';

final taskProvider = StateNotifierProvider<TaskNotifier, TaskState>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return TaskNotifier(repository);
});
