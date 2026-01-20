import 'package:flutter/material.dart';

import 'tasktracker.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expense Tracker App',
      home: Tasktracker(),
      debugShowCheckedModeBanner: false,
    );
  }
}
