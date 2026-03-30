import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:todoapp_riverpod/data/models/task.dart';
import 'package:todoapp_riverpod/data/repositories/repositories.dart';
import 'package:todoapp_riverpod/provider/task/task_state.dart';

class TaskNotifier extends StateNotifier<TaskState> {
  final TaskRepository _repository;
  TaskNotifier(this._repository) : super(const TaskState.initial()) {
    //load all task as soon the app opens or instance of this class is created
    Future.microtask(getTasks);
  }

  Future<void> createTask(Task task) async {
    try {
      await _repository.createTask(task);
     await getTasks();
    } catch (err) {
      debugPrint(err.toString());
    }
  }

  Future<void> deleteTask(Task task) async {
    try {
      await _repository.deleteTask(task);
     await getTasks();
    } catch (err) {
      debugPrint(err.toString());
    }
  }

  Future<void> updateTask(Task task) async {
    try {
      final isCompleted = !task.isCompleted;
      final updatedTask = task.copyWith(isCompleted: isCompleted);
      await _repository.updateTask(updatedTask);
    await  getTasks();
    } catch (err) {
      debugPrint(err.toString());
    }
  }

  Future<void> getTasks() async {
    try {
      final tasks = await _repository.getAllTasks();
      state = state.copyWith(tasks: tasks);
    } catch (err) {
      debugPrint(err.toString());
    }
  }
}
