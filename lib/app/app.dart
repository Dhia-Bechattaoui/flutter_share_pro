import 'package:flutter/material.dart';
import 'package:flutter_share_pro/core/theme/app_theme.dart';
import 'package:flutter_share_pro/features/sharing/presentation/pages/home_page.dart';

/// Main application widget for Flutter Share Pro.
///
/// This widget configures the Material app with proper theming,
/// routing, and state management setup.
class FlutterShareProApp extends StatelessWidget {
  const FlutterShareProApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Flutter Share Pro',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        home: const HomePage(),
        debugShowCheckedModeBanner: false,
      );
}
