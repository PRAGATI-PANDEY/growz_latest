import 'dart:convert';
import 'dart:io';
import '../sources/token_service.dart';
import 'package:http/http.dart' as http;

class ApiService {
  // final String authBaseUrl = "https://ravenously-sufferable-agustina.ngrok-free.dev";
  // final String resourceBaseUrl = "https://waitingly-parklike-ossie.ngrok-free.dev";

  final String baseUrl = "https://makeover-widely-variable.ngrok-free.dev";

  Future<Map<String, String>> _getHeaders() async {
    final token = await TokenService().getToken();
    return {
      "Content-Type": "application/json",
      "Accept": "application/json",
      "ngrok-skip-browser-warning": "true", // 👈 ADD THIS
      if (token != null) "Authorization": "Bearer $token",
    };
  }

  // --- GET METHOD ---
  Future<http.Response> get(String endpoint, {bool isAuth = false}) async {
    final url = "$baseUrl/$endpoint";


    final headers = await _getHeaders();

    try {
      final response = await http.get(
        Uri.parse(url),
        headers: headers,
      );
      return _handleResponse(response);
    } on SocketException {
      throw Exception("No Internet Connection");
    }
  }


  Future<http.Response> post(String endpoint, Map<String, dynamic> body, {bool isAuth = true}) async {
    final url = "$baseUrl/$endpoint";


    final headers = await _getHeaders();

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: jsonEncode(body),
      );
      return _handleResponse(response);
    } on SocketException {
      throw Exception("No Internet Connection");
    }
  }

  // --- Response Handler ---
  http.Response _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response;
    } else {
      final Map<String, dynamic> errorData = jsonDecode(response.body);
      // 'detail' ya 'message' jo bhi aapka API bhej raha ho
      throw Exception(errorData['message'] ?? errorData['detail'] ?? "Error: ${response.statusCode}");
    }
  }
}