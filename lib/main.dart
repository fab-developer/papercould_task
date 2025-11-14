import 'package:flutter/material.dart';
import 'package:papercould_task/providers/task_provider.dart';
import 'package:papercould_task/screens/home_screen.dart';
import 'package:papercould_task/common/theme.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => TaskProvider())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'PaperCloud Task CRUD',
        theme: appTheme,
        home: const HomeScreen(),
      ),
    );
  }
}
