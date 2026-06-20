import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/finance_provider.dart';
import 'theme/app_theme.dart';
import 'widgets/root_shell.dart';

void main() {
  runApp(const FinanceCompanionApp());
}

class FinanceCompanionApp extends StatelessWidget {
  const FinanceCompanionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FinanceProvider(),
      child: MaterialApp(
        title: 'Finance Companion',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const RootShell(),
      ),
    );
  }
}
