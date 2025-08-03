class UserModel {
  final String id;
  final String email;
  final String token;
  final String name;

  UserModel({
    required this.id,
    required this.email,
    required this.token,
    required this.name,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      email: map['email'],
      token: map['token'],
      name: map['userInfo']['name'],
    );
  }
}
