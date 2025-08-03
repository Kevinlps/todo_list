# 📋 Flutter To-Do List App

Um aplicativo profissional de lista de tarefas (To-Do List) desenvolvido em **Flutter**, com backend completo utilizando o **Back4App (Parse Server)**. Permite **cadastro, login, criação e edição** de tarefas por usuário, com autenticação segura e dados persistentes.

## 🚀 Funcionalidades

- 🔐 Cadastro e login de usuários
- 🧠 Autenticação com Session Token via Parse
- ✅ Criação de tarefas com título e descrição
- 📝 Edição e visualização de tarefas
- 🔒 Armazenamento seguro com `flutter_secure_storage`

---

## 🧱 Estrutura do Projeto

```bash
lib/
├── main.dart
├── app.dart
├── core/
│   └── config.dart
├── models/
│   ├── user_model.dart
│   └── table_model.dart
├── services/
│   ├── auth_service.dart
│   └── table_service.dart
├── views/
│   ├── login_page.dart
│   ├── register_page.dart
│   ├── home_page.dart
│   └── task_detail_page.dart
├── widgets/
│   └── task_card.dart
└── controllers/
    ├── auth_controller.dart
    └── table_controller.dart

##⚙️Tecnologias Utilizadas
Flutter 3.x

Dart

Back4App (Parse Server)

flutter_secure_storage

provider

http

