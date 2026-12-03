
import 'dart:convert';
import 'dart:developer' as developer;
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class UserService {
  final String url =
      'https://jsonplaceholder.typicode.com/users';

  Future<List<UserModel>> fetchUsers() async {
    try {
      final response = await http
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final List<dynamic> data =
            jsonDecode(response.body);

        final users = data
            .map((json) => UserModel.fromJson(json))
            .toList();

        developer.log(
          'Berhasil mengambil ${users.length} pengguna',
          name: 'UserService',
        );

        return users;
      } else {
        throw Exception(
          'Gagal mengambil data: ${response.statusCode}',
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
