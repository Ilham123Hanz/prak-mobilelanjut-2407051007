
import 'dart:convert';
import 'dart:developer' as developer;

import 'package:http/http.dart' as http;

import '../models/user_model.dart';

class UserService {
  static const String baseUrl =
      'https://jsonplaceholder.typicode.com/users';

  Future<List<User>> fetchUsers() async {
    try {
      final response = await http.get(
        Uri.parse(baseUrl),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data =
            jsonDecode(response.body);

        final users = data.map((item) {
          return User.fromJson(item);
        }).toList();

        developer.log(
          'Berhasil mengambil ${users.length} data pengguna',
          name: 'UserService',
        );

        return users;
      } else {
        throw Exception(
          'Gagal mengambil data. Status: ${response.statusCode}',
        );
      }
    } catch (e, stackTrace) {
      developer.log(
        'Gagal mengambil data pengguna',
        name: 'UserService',
        error: e,
        stackTrace: stackTrace,
      );

      rethrow;
    }
  }
}
