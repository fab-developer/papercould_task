import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:papercould_task/models/task_model.dart';

class TaskFormController extends GetxController {
  final formKey = GlobalKey<FormState>();

  late TextEditingController titleController;
  late TextEditingController descriptionController;
  Rx<DateTime> dueDate = DateTime.now().obs;
  RxBool isCompleted = false.obs;

  TaskModel? task;
  int? index;

  TaskFormController(this.task, this.index) {
    task ??= TaskModel(
      id: null,
      title: '',
      description: '',
      dueDate: DateTime.now(),
      isCompleted: false,
    );

    titleController = TextEditingController(text: task!.title ?? '');
    descriptionController = TextEditingController(
      text: task!.description ?? '',
    );
    dueDate.value = task!.dueDate ?? DateTime.now();
    isCompleted.value = task!.isCompleted ?? false;
  }

  void toggleCompleted(bool value) {
    isCompleted.value = value;
  }

  void setDate(DateTime date) {
    dueDate.value = date;
  }

  TaskModel createTask(int nextId) {
    return TaskModel(
      id: task!.id ?? nextId,
      title: titleController.text.trim(),
      description: descriptionController.text.trim(),
      dueDate: dueDate.value,
      isCompleted: isCompleted.value,
    );
  }

  void disposeControllers() {
    titleController.dispose();
    descriptionController.dispose();
  }

  Future<void> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dueDate.value,
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != dueDate.value) {
      setDate(picked);
    }
  }

  bool validate() => formKey.currentState?.validate() ?? false;
}
