import 'dart:convert';
import '../models/auth_model.dart';
import '../models/auth_sucess_model.dart';
import '../sources/api_service.dart';
import '../sources/token_service.dart';

class AuthRepository {
  final ApiService _apiService;
  AuthRepository(this._apiService);


  Future<LoginResponse> login(String email, String password) async {

    final response = await _apiService.post(
      "auth/login",
      {
        "email": email,
        "password": password,
      },
      isAuth: true,
    );

    if (response.statusCode == 200 || response.statusCode == 201) {

      final Map<String, dynamic> data = json.decode(response.body);

      final loginResponse = LoginResponse.fromJson(data);

// 🔐 token save करो
      await TokenService().saveToken(loginResponse.token);

      return loginResponse;
      // final Map<String, dynamic> data = json.decode(response.body);
      // return LoginResponse.fromJson(data);
    } else {
      throw Exception("Login Failed: ${response.statusCode}");
    }
  }

  // Future<Map<String, dynamic>> verifyMfa(String token, String otp) async {
  //   final response = await _apiService.post(
  //     "api/v1/auth/login/challenge",
  //     {
  //       "challenge_token": token,
  //       "mfa_code": otp,
  //     },
  //     isAuth: true,
  //   );
  //
  //   if (response.statusCode == 200) {
  //     return json.decode(response.body);
  //   } else {
  //     final error = json.decode(response.body);
  //     throw Exception(error['message'] ?? "OTP Verification Failed");
  //   }
  // }
  // Future<AuthSuccessResponse> verifyMfaChallenge({
  //   required String challengeToken,
  //   required String otp,
  // }) async {
  //   final response = await _apiService.post(
  //     "api/v1/auth/mfa/challenge/verify",
  //     {
  //       "challenge_token": challengeToken,
  //       "delivery_otp": otp,
  //       "totp_code": otp,
  //     },
  //     isAuth: true,
  //   );
  //
  //   if (response.statusCode == 200||response.statusCode==201) {
  //     return AuthSuccessResponse.fromJson(json.decode(response.body));
  //   } else {
  //
  //     final error = json.decode(response.body);
  //
  //     throw Exception(error['detail'] ?? "Verification failed");
  //   }
  // }
  Future<void> logout(String token) async {
    final response = await _apiService.post(
      "api/v1/auth/logout",
      {}, // Empty body
      isAuth: true,

    );

    if (response.statusCode != 200) {
      throw Exception("Logout failed from server");
    }
  }
}