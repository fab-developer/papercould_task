import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:papercould_task/controllers/task_controller.dart';
import 'package:papercould_task/models/task_model.dart';
import 'package:papercould_task/screens/task_screen.dart';
import 'package:papercould_task/widgets/task_card.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final TaskController taskController = Get.put(TaskController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Task List", style: Theme.of(context).textTheme.titleLarge),
        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(() => TaskScreen(task: TaskModel(), index: 0));
        },
        child: const Icon(Icons.add),
      ),

      body: Center(
        child: RefreshIndicator(
          onRefresh: () => taskController.fetchInitialTasks(),
          child: Obx(() {
            final tasks = taskController.lstTasks;

            return tasks.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('No Tasks Found.'),
                        IconButton(
                          onPressed: () => taskController.fetchInitialTasks(),
                          icon: const Icon(Icons.refresh),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: tasks.length,
                    itemBuilder: (context, index) =>
                        TaskCard(task: tasks[index], index: index),
                  );
          }),
        ),
      ),
    );
  }
}
