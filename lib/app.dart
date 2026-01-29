import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'screens/main_page.dart';

class BudgetApp extends StatelessWidget {
  const BudgetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Budget Bulanan',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: const MainPage(),
    );
  }
}
