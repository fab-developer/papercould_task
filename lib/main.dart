import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:papercould_task/common/theme.dart';
import 'package:papercould_task/controllers/task_controller.dart';
import 'package:papercould_task/screens/home_screen.dart';

void main() {
  Get.put(TaskController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PaperCloud Task CRUD with GetX',
      theme: appTheme,
      home: HomeScreen(),
    );
  }
}
