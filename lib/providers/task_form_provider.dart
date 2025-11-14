import 'package:flutter/material.dart';
import 'package:papercould_task/models/task_model.dart';

class TaskFormProvider with ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late DateTime dueDate;
  bool isCompleted = false;
  TaskModel? task;
  int index;

  TaskFormProvider(this.task, this.index) {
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
    dueDate = task!.dueDate ?? DateTime.now();
    isCompleted = task!.isCompleted ?? false;
  }

  void toggleCompleted(bool? value) {
    isCompleted = value ?? false;
    notifyListeners();
  }

  void setDate(DateTime date) {
    dueDate = date;
    notifyListeners();
  }

  Future<void> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dueDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != dueDate) {
      setDate(picked);
    }
  }

  TaskModel createTask(int nextId) {
    return TaskModel(
      id: task!.id ?? nextId,
      title: titleController.text.trim(),
      description: descriptionController.text.trim(),
      dueDate: dueDate,
      isCompleted: isCompleted,
    );
  }

  void disposeControllers() {
    titleController.dispose();
    descriptionController.dispose();
  }

  bool validate() => formKey.currentState?.validate() ?? false;
}
