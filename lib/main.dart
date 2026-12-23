import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'screens/activity_list_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  );
  runApp(const ActivityListApp());
}

class ActivityListApp extends StatelessWidget {
  const ActivityListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'รายการกิจกรรม',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F6FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF4F6FA),
          foregroundColor: Color(0xFF0F172A),
          elevation: 0,
        ),
      ),
      home: const ActivityListScreen(),
    );
  }
}
