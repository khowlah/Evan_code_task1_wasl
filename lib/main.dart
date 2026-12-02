import 'package:flutter/material.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'screens/orders_screen.dart';

void main() {
  runApp(const WassilApp());
}

/// Root widget for the WASSIL Arabic RTL Order Management Dashboard.
class WassilApp extends StatelessWidget {
  const WassilApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '${AppConstants.appTitle} | ${AppConstants.appSubtitle}',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: OrdersScreen(),
    );
  }
}
