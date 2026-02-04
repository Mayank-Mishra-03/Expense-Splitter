import 'package:expense_splitter/screens/dashboard_screen.dart';
import 'package:expense_splitter/screens/group_details_screen.dart';
import 'package:expense_splitter/theme/app_theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Expense Splitter',
      theme: AppTheme.darkTheme,
      home: const DashboardScreen(),
      routes: {
        '/group_details': (context) => const GroupDetailsScreen(),
      },
    );
  }
}
