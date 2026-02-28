import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:papercould_task/models/task_model.dart';
import 'package:papercould_task/controllers/task_form_controller.dart';
import 'package:papercould_task/controllers/task_controller.dart';

class TaskScreen extends StatelessWidget {
  final TaskModel? task;
  final int index;

  const TaskScreen({super.key, this.task, required this.index});

  @override
  Widget build(BuildContext context) {
    // Inject controller into GetX dependency system
    final controller = Get.put(TaskFormController(task, index));

    // Global task controller (replacing TaskProvider)
    final taskController = Get.find<TaskController>();

    final isEditing = controller.task?.id != null;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          isEditing ? 'Edit Task' : 'Add Task',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// --- Title Field
              Card(
                elevation: 8,
                child: TextFormField(
                  controller: controller.titleController,
                  style: Theme.of(context).textTheme.bodyMedium,
                  decoration: const InputDecoration(labelText: 'Title'),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Title cannot be empty';
                    }
                    return null;
                  },
                ),
              ),

              const SizedBox(height: 12),

              /// --- Description Field
              Card(
                elevation: 8,
                child: TextFormField(
                  controller: controller.descriptionController,
                  style: Theme.of(context).textTheme.bodyMedium,
                  decoration: const InputDecoration(labelText: 'Description'),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Description cannot be empty';
                    }
                    return null;
                  },
                ),
              ),

              const SizedBox(height: 12),

              /// --- Date Picker (GetX Observer)
              InkWell(
                onTap: () => controller.selectDate(context),
                child: Card(
                  elevation: 8,
                  child: Obx(
                    () => Container(
                      height: 54,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Theme.of(context).primaryColor,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.calendar_today,
                              color: Theme.of(context).primaryColor,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Due Date: ${controller.dueDate.value.toString().split(" ")[0]}',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              /// --- Completed Checkbox
              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Checkbox(
                      value: controller.isCompleted.value,
                      onChanged: (v) => controller.toggleCompleted(v ?? false),
                    ),
                    Text(
                      'Task Completed',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// --- Save / Update Buttons
              Column(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      if (controller.validate()) {
                        final newTask = controller.createTask(
                          taskController.lstTasks.length + 1,
                        );

                        if (isEditing) {
                          final id = taskController.lstTasks.indexWhere(
                            (t) => t.id == controller.task!.id,
                          );
                          taskController.updateTask(id, newTask);

                          Get.snackbar(
                            "Success",
                            "Task Updated!",
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        } else {
                          taskController.addTask(newTask);

                          Get.snackbar(
                            "Success",
                            "Task Added!",
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        }

                        Get.back();
                      }
                    },
                    child: Text(isEditing ? 'Update Task' : 'Save Task'),
                  ),

                  const SizedBox(height: 12),

                  /// --- Delete Button (Only in Edit Mode)
                  if (isEditing)
                    ElevatedButton(
                      onPressed: () {
                        final id = taskController.lstTasks.indexWhere(
                          (t) => t.id == controller.task!.id,
                        );
                        taskController.deleteTask(id);

                        Get.snackbar(
                          "Deleted",
                          "Task Deleted!",
                          snackPosition: SnackPosition.BOTTOM,
                        );

                        Get.back();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.shade100,
                      ),
                      child: const Text(
                        'Delete Task',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
