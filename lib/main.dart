import 'package:flutter/material.dart';

import 'screens/meal_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TH3 - Ứng dụng gọi API',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const MealListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
