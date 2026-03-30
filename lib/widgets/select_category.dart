import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todoapp_riverpod/provider/category_provider.dart';
import 'package:todoapp_riverpod/utils/task_categories.dart';
import 'package:todoapp_riverpod/widgets/widgets.dart';

class SelectCategory extends ConsumerWidget {
  const SelectCategory({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final selectedCategory = ref.watch(categoryProvider);
    final categories = TaskCategory.values.toList();

    return SizedBox(
      height: 60,
      child: Row(
        children: [
          Text('Category', style: textTheme.titleLarge),
          const SizedBox(width: 10),
          Expanded(
            child: ListView.separated(
              itemCount: categories.length,
              physics: const AlwaysScrollableScrollPhysics(),
              scrollDirection: Axis.horizontal,

              itemBuilder: (context, index) {
                final category = categories[index];
                return InkWell(
                  borderRadius: BorderRadius.circular(30),
                  onTap: () {
                    ref.read(categoryProvider.notifier).state = category;
                  },
                  child: CircleContainer(
                    color: category.color.withValues(alpha: 0.3),
                    child: Icon(
                      category.icon,
                      color: category == selectedCategory
                          ? colorScheme.primary
                          : category.color,
                    ),
                  ),
                );
              },
              separatorBuilder: (BuildContext context, int index) {
                return const SizedBox(width: 8);
              },
            ),
          ),
        ],
      ),
    );
  }
}
