import 'package:flutter/material.dart';
import 'package:papercould_task/models/task_model.dart';
import 'package:papercould_task/providers/task_provider.dart';
import 'package:papercould_task/screens/task_screen.dart';
import 'package:provider/provider.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({super.key, required this.task, required this.index});

  final TaskModel task;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskProvider>(
      builder: (context, taskProvider, child) {
        final currentTask = taskProvider.lstTasks[index];

        return Card(
          elevation: 8,
          shadowColor: Theme.of(context).cardTheme.shadowColor,
          borderOnForeground: true,
          child: ListTile(
            leading: currentTask.isCompleted ?? false
                ? Icon(Icons.check_box, color: Colors.green)
                : Icon(Icons.check_box_outline_blank),
            title: Text(
              currentTask.title ?? 'No Title',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            subtitle: Text(
              currentTask.description ?? 'No Desc',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.timer_rounded,
                  color: currentTask.isCompleted! ? Colors.green : Colors.red,
                ),
                Text(currentTask.dueDate.toString().split(' ')[0]),
              ],
            ),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    TaskScreen(task: currentTask, index: index),
              ),
            ),
          ),
        );
      },
    );
  }
}
