import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todoapp_riverpod/config/routes/routes.dart';
import 'package:todoapp_riverpod/config/theme/app_theme.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final routerConfig = ref.watch(routeProvider);
    return MaterialApp.router(
      routerConfig: routerConfig,
      theme: AppTheme.light,
      debugShowCheckedModeBanner: false,
    );
  }
}
