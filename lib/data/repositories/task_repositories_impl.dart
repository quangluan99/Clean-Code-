import 'package:todoapp_riverpod/data/datasource/task_datasource.dart';
import 'package:todoapp_riverpod/data/models/task.dart';
import 'package:todoapp_riverpod/data/repositories/repositories.dart';

class TaskRepositoriesImpl implements TaskRepository {
  final TaskDatasource _datasource;

  TaskRepositoriesImpl(this._datasource);

  @override
  Future<void> createTask(Task task) async {
    try {
      await _datasource.addTask(task);
    } catch (err) {
      throw '$err';
    }
  }

  @override
  Future<void> deleteTask(Task task) async {
    try {
      await _datasource.deleteTask(task);
    } catch (err) {
      throw '$err';
    }
  }

  @override
  Future<List<Task>> getAllTasks() async {
    try {
      return await _datasource.getAllTasks();
    } catch (err) {
      throw '$err';
    }
  }

  @override
  Future<void> updateTask(Task task) async {
    try {
      _datasource.updateTask(task);
    } catch (err) {
      throw '$err';
    }
  }
}
