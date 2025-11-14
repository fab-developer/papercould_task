import 'package:flutter/material.dart';
import 'package:papercould_task/models/task_model.dart';
import 'package:papercould_task/providers/task_provider.dart';
import 'package:papercould_task/screens/task_screen.dart';
import 'package:papercould_task/widgets/task_card.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<TaskProvider>(context, listen: false).fetchTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Task List', style: Theme.of(context).textTheme.titleLarge),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return TaskScreen(task: TaskModel(), index: 0);
              },
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: Consumer<TaskProvider>(
        builder: (context, taskProvider, child) => Center(
          child: RefreshIndicator(
            onRefresh: () => taskProvider.fetchInitialTasks(),
            color: Theme.of(context).primaryColor,
            child: taskProvider.lstTasks.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'No Tasks Found.\n Refresh to load dummy tasks or add new tasks',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),

                        IconButton(
                          onPressed: () => taskProvider.fetchInitialTasks(),
                          icon: Icon(
                            Icons.refresh,
                            color: Theme.of(context).iconTheme.color,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: taskProvider.lstTasks.length,
                    itemBuilder: (BuildContext context, int index) {
                      return TaskCard(
                        task: taskProvider.lstTasks[index],
                        index: index,
                      );
                    },
                  ),
          ),
        ),
      ),
    );
  }
}
