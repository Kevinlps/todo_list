import '../models/table_model.dart';
import '../services/table_service.dart';

class TableController {
  final TableService service;
  List<TableModel> tasks = [];

  TableController(String token) : service = TableService(token);

  Future<void> loadTasks() async {
    tasks = await service.getAll();
  }

  Future<void> addTask(String title, String description) async {
    await service.create(title, description);
  }

  Future<void> updateTask(String id, String title, String description) async {
    await service.update(id, title, description);
  }
}
