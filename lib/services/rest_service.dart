import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class RestService {
  final String baseUrl = "https://jsonplaceholder.typicode.com";

  Future<List<User>> getUsers() async {
    final response = await http.get(Uri.parse("$baseUrl/users"));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => User.fromJson(e)).toList();
    } else {
      throw Exception("Error REST: ${response.statusCode}");
    }
  }
}
