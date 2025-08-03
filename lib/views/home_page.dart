import 'package:flutter/material.dart';
import '../controllers/table_controller.dart';
import '../models/user_model.dart';
import 'task_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late TableController controller;

  @override
  void didChangeDependencies() {
    final user = ModalRoute.of(context)!.settings.arguments as UserModel;
    controller = TableController(user.token);
    controller.loadTasks().then((_) => setState(() {}));
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Minhas Tarefas')),
      body: ListView.builder(
        itemCount: controller.tasks.length,
        itemBuilder: (context, index) {
          final task = controller.tasks[index];
          return ListTile(
            title: Text(task.title),
            subtitle: Text(task.description),
            onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => TaskDetailPage(task: task, controller: controller))),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => TaskDetailPage(controller: controller))),
        child: const Icon(Icons.add),
      ),
    );
  }
}
