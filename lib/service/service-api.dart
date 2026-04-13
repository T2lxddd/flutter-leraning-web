import 'dart:convert';

import 'package:http/http.dart' as http;

class AuthService {
  Future<Map> login(String username, String password) async {
    final url = Uri.parse('http://localhost:3001/auth/login');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return data;
    }
    if (response.statusCode == 400) {
      throw Exception('Invalid credentials');
    } else {
      throw Exception('Failed to login');
    }
  }

  Future<Map> register(String username, String password) async {
    final url = Uri.parse('http://localhost:3001/auth/register');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return data;
    }
    if (response.statusCode == 400) {
      throw Exception('Invalid credentials');
    } else {
      throw Exception('Failed to register');
    }
  }
}
