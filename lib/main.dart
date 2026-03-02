import 'package:flutter/material.dart';
import 'screens/forest_list_screen.dart';

void main() {
  runApp(const ForestSurveyApp());
}

class ForestSurveyApp extends StatelessWidget {
  const ForestSurveyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ForestListScreen(),
    );
  }
}
