import 'package:flutter/material.dart';
import 'register_page.dart';
import '../controllers/auth_controller.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final controller = AuthController();
  final email = TextEditingController();
  final password = TextEditingController();

  void login() async {
    try {
      await controller.login(email.text, password.text);
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/home', arguments: controller.user);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(controller: email, decoration: const InputDecoration(labelText: 'Email')),
          TextField(controller: password, obscureText: true, decoration: const InputDecoration(labelText: 'Senha')),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: login, child: const Text('Entrar')),
          TextButton(onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterPage()));
          }, child: const Text('Cadastrar')),
        ]),
      ),
    );
  }
}
