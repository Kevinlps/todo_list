import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/config.dart';
import '../models/table_model.dart';

class TableService {
  final String token;

  TableService(this.token);

  Future<List<TableModel>> getAll() async {
    final res = await http.post(
      Uri.parse('${apiUrl}create-table-get-all'),
      headers: {
        'X-Parse-Application-Id': appId,
        'X-Parse-REST-API-Key': restKey,
        'X-Parse-Session-Token': token,
      },
    );

    final body = jsonDecode(res.body);
    return List<Map<String, dynamic>>.from(body['result'])
        .map((e) => TableModel.fromMap(e))
        .toList();
  }

  Future<void> create(String title, String description) async {
    final res = await http.post(
      Uri.parse('${apiUrl}create-table'),
      headers: {
        'X-Parse-Application-Id': appId,
        'X-Parse-REST-API-Key': restKey,
        'X-Parse-Session-Token': token,
        'Content-Type': 'application/json',
      },
      body: jsonEncode({'title': title, 'description': description}),
    );

    if (res.statusCode != 200) {
      throw Exception('Erro ao criar tarefa');
    }
  }

  Future<void> update(String id, String title, String description) async {
    await http.post(
      Uri.parse('${apiUrl}create-table-update-id'),
      headers: {
        'X-Parse-Application-Id': appId,
        'X-Parse-REST-API-Key': restKey,
        'X-Parse-Session-Token': token,
        'Content-Type': 'application/json',
      },
      body: jsonEncode({'id': id, 'title': title, 'description': description}),
    );
  }
}
