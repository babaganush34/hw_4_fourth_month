import 'package:flutter/material.dart';
import 'package:fourth_m_hw_4/ui/list_todo/presentation/list_todo_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ListTodoPage(),
    );
  }
}
