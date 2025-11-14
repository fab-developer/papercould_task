import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:papercould_task/models/task_model.dart';
import 'package:papercould_task/providers/task_form_provider.dart';
import 'package:papercould_task/providers/task_provider.dart';

class TaskScreen extends StatefulWidget {
  final TaskModel? task;
  final int index;

  const TaskScreen({super.key, this.task, required this.index});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TaskFormProvider(widget.task, widget.index),
      builder: (context, _) => const _TaskFormView(),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}

class _TaskFormView extends StatelessWidget {
  const _TaskFormView();

  @override
  Widget build(BuildContext context) {
    final formProvider = Provider.of<TaskFormProvider>(context);
    final taskProvider = Provider.of<TaskProvider>(context, listen: false);
    final isEditing = formProvider.task?.id != null;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        iconTheme: Theme.of(context).iconTheme,
        title: Text(
          isEditing ? 'Edit Task' : 'Add Task',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: formProvider.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Card(
                elevation: 8,
                shadowColor: Theme.of(context).cardTheme.surfaceTintColor,
                child: TextFormField(
                  controller: formProvider.titleController,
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

              Card(
                elevation: 8,
                shadowColor: Colors.blue,
                child: TextFormField(
                  controller: formProvider.descriptionController,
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

              InkWell(
                onTap: () => formProvider.selectDate(context),
                child: Card(
                  elevation: 8,
                  shadowColor: Theme.of(context).primaryColor,
                  child: Container(
                    height: 54,
                    decoration: BoxDecoration(
                      border: Border.all(color: Theme.of(context).primaryColor),
                      borderRadius: BorderRadius.circular(8.0),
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
                            'Due Date: ${formProvider.dueDate.toLocal().toString().split(' ')[0]}',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Checkbox(
                    fillColor: Theme.of(context).checkboxTheme.fillColor,
                    shape: Theme.of(context).checkboxTheme.shape,
                    value: formProvider.isCompleted,
                    onChanged: formProvider.toggleCompleted,
                  ),
                  Text(
                    'Task Completed',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
              const SizedBox(height: 20),

              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      if (formProvider.validate()) {
                        final newTask = formProvider.createTask(
                          taskProvider.lstTasks.length + 1,
                        );

                        if (isEditing) {
                          final id = taskProvider.lstTasks.indexWhere(
                            (t) => t.id == formProvider.task!.id,
                          );

                          taskProvider.updateTask(id, newTask);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Task Updated!'),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        } else {
                          taskProvider.addTask(newTask);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Task Added!'),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        }

                        Navigator.pop(context);
                      }
                    },
                    child: Text(isEditing ? 'Update Task' : 'Save Task'),
                  ),
                  const SizedBox(height: 12),

                  if (isEditing)
                    ElevatedButton(
                      onPressed: () {
                        final id = taskProvider.lstTasks.indexWhere(
                          (t) => t.id == formProvider.task!.id,
                        );
                        taskProvider.deleteTask(id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Task Deleted!'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                        Navigator.pop(context);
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
