import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/app_theme.dart';
import 'presentation/shell/app_shell.dart';

void main() {
  runApp(const ProviderScope(child: FinHealthApp()));
}

class FinHealthApp extends StatelessWidget {
  const FinHealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FinHealth — Cyber Economy Financial Health Analyzer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const AppShell(),
    );
  }
}
