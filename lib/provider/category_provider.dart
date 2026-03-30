import 'package:flutter_riverpod/legacy.dart';
import 'package:todoapp_riverpod/utils/utils.dart';

final categoryProvider = StateProvider.autoDispose<TaskCategory>((ref) {
  return TaskCategory.others;
});
