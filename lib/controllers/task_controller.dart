import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:papercould_task/models/task_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TaskController extends GetxController {
  final formKey = GlobalKey<FormState>();

  late TaskModel task;
  final RxList<TaskModel> _lstTasks = <TaskModel>[].obs;
  RxList<TaskModel> get lstTasks => _lstTasks;

  @override
  void onInit() {
    super.onInit();
    fetchTasks();
  }

  Future<void> fetchInitialTasks() async {
    await Future.delayed(const Duration(seconds: 2));

    _lstTasks.assignAll(<TaskModel>[
      TaskModel(
        id: 1,
        title: 'Task From Shared Pref 1',
        description: 'Already saved task',
        isCompleted: false,
        dueDate: DateTime.now().add(const Duration(days: 7)),
      ),
      TaskModel(
        id: 2,
        title: 'Task from Shared Pref 2',
        description: 'Already saved task',
        isCompleted: true,
        dueDate: DateTime.now().add(const Duration(days: 3)),
      ),
    ]);
    _saveToPrefs();
  }

  Future<void> fetchTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final String? tasksString = prefs.getString('tasks');

    if (tasksString != null) {
      final List<dynamic> jsonList = jsonDecode(tasksString);
      final List<TaskModel> tasks = jsonList
          .map((jsonItem) => TaskModel.fromMap(jsonItem))
          .toList();
      _lstTasks.assignAll(tasks);
    } else {
      await fetchInitialTasks();
    }
  }

  Future<void> _saveToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = _lstTasks.map((task) => task.toMap()).toList();
    prefs.setString('tasks', jsonEncode(jsonList));
  }

  void addTask(TaskModel task) async {
    _lstTasks.add(task);
    await _saveToPrefs();
  }

  void deleteTask(int index) async {
    _lstTasks.removeAt(index);
    await _saveToPrefs();
  }

  void updateTask(int index, TaskModel task) async {
    _lstTasks[index] = task;
    await _saveToPrefs();
  }

  void setDueDate(int index, DateTime value) async {
    _lstTasks[index].dueDate = value;
  }

  void setCheckBoxValue(index, bool value) async {
    _lstTasks[index].isCompleted = value;
  }
}
