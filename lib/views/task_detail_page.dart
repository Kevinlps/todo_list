import 'package:flutter/material.dart';
import '../models/table_model.dart';
import '../controllers/table_controller.dart';

class TaskDetailPage extends StatefulWidget {
  final TableModel? task;
  final TableController controller;

  const TaskDetailPage({super.key, this.task, required this.controller});

  @override
  State<TaskDetailPage> createState() => _TaskDetailPageState();
}

class _TaskDetailPageState extends State<TaskDetailPage> {
  final title = TextEditingController();
  final description = TextEditingController();

  @override
  void initState() {
    if (widget.task != null) {
      title.text = widget.task!.title;
      description.text = widget.task!.description;
    }
    super.initState();
  }

  void save() async {
    try {
      if (widget.task == null) {
        await widget.controller.addTask(title.text, description.text);
      } else {
        await widget.controller.updateTask(widget.task!.id, title.text, description.text);
      }
      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalhes da Tarefa')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(controller: title, decoration: const InputDecoration(labelText: 'Título')),
          TextField(controller: description, decoration: const InputDecoration(labelText: 'Descrição')),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: save, child: const Text('Salvar')),
        ]),
      ),
    );
  }
}
