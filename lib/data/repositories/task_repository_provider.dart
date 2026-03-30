import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todoapp_riverpod/data/datasource/datasource.dart';
import 'package:todoapp_riverpod/data/repositories/repositories.dart';

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  final datasource = ref.watch(taskDatasourceProvider);
  return TaskRepositoriesImpl(datasource);
});
