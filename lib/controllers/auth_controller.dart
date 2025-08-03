import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthController {
  final _authService = AuthService();
  UserModel? user;

  Future<void> login(String email, String password) async {
    user = await _authService.login(email, password);
  }

  Future<void> register(String name, String email, String password) async {
    await _authService.register(name, email, password);
  }
}
