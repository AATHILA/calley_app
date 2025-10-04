import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/register_request.dart';
import '../models/register_response.dart';

class AuthService {
  Future<RegisterResponse> registerUser(RegisterRequest request) async {
    final url = Uri.parse('https://mock-api.calleyacd.com/api/auth/register');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(request.toJson()),
      );

      final json = jsonDecode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return RegisterResponse(
          success: true,
          message: 'Registration Successfully',
          data: null,
        );
      } else {
        return RegisterResponse(
          success: false,
          message: json['message'] ?? 'Registration failed',
          data: null,
        );
      }
    } catch (e) {
      return RegisterResponse(
        success: false,
        message: 'An error occurred: $e',
        data: null,
      );
    }
  }
}
