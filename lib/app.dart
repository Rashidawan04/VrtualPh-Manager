
import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'screens/dashboard_screen.dart';

class VrtualPhApp extends StatelessWidget {
  const VrtualPhApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VrtualPh Manager',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const DashboardScreen(),
    );
  }
}
