import 'package:flutter/material.dart';
import '../models/table_model.dart';

class TaskCard extends StatelessWidget {
  final TableModel task;
  final VoidCallback onTap;

  const TaskCard({super.key, required this.task, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      shadowColor: Colors.indigo.withOpacity(0.2),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(task.title, style: Theme.of(context).textTheme.titleLarge),
        subtitle: Text(task.description, maxLines: 2, overflow: TextOverflow.ellipsis),
        trailing: const Icon(Icons.chevron_right_rounded, size: 28),
        onTap: onTap,
      ),
    );
  }
}
