import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/config.dart';
import '../models/user_model.dart';

class AuthService {
  Future<UserModel> login(String email, String password) async {
    final res = await http.post(
      Uri.parse('${apiUrl}login'),
      headers: {
        'X-Parse-Application-Id': appId,
        'X-Parse-REST-API-Key': restKey,
        'Content-Type': 'application/json',
      },
      body: jsonEncode({'email': email, 'password': password}),
    );

    final body = jsonDecode(res.body);
    if (res.statusCode == 200 && body['result'] != null) {
      return UserModel.fromMap(body['result']);
    } else {
      throw Exception(body['error'] ?? 'Erro ao fazer login');
    }
  }

  Future<void> register(String name, String email, String password) async {
    final res = await http.post(
      Uri.parse('${apiUrl}sign-up'),
      headers: {
        'X-Parse-Application-Id': appId,
        'X-Parse-REST-API-Key': restKey,
        'Content-Type': 'application/json',
      },
      body: jsonEncode({'name': name, 'email': email, 'password': password}),
    );

    if (res.statusCode != 200) {
      final body = jsonDecode(res.body);
      throw Exception(body['error'] ?? 'Erro ao registrar usuário');
    }
  }
}
