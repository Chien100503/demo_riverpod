// user_provider.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';

@riverpod
Future<User> fetchUser(Ref ref, { required int userId }) async {
  final json = await UserApi.getUser(userId);
  return User.fromJson(json);
}

class UserApi {
  static Future<Map<String, dynamic>> getUser(int userId) async {
    await Future.delayed(const Duration(seconds: 1));
    return {
      'id': userId,
      'name': 'User $userId',
      'email': 'email $userId'
    };
  }
}

class User {
  final int id;
  final String name;
  final String email;

  User({required this.id, required this.name, required this.email});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
    );
  }
}