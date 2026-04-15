import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/repositories/auth_repository.dart';
import '../data/sources/api_service.dart';
import '../data/sources/token_service.dart';
import '../screens/login_page.dart';

final authRepositoryProvider = Provider((ref) => AuthRepository(ApiService()));

class AuthState {
  final bool isLoading;
  final String? error;
  final String? challengeToken;

  AuthState({this.isLoading = false, this.error, this.challengeToken});

  AuthState copyWith({bool? isLoading, String? error, String? challengeToken}) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      challengeToken: challengeToken ?? this.challengeToken,
    );
  }
}
final tokenServiceProvider = Provider((ref) => TokenService());

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _repository;
  final TokenService _tokenService;
  AuthNotifier(this._repository,this._tokenService) : super(AuthState());

  Future<bool> login(String email, String password) async {
    try {
      state = state.copyWith(isLoading: true);

      await _repository.login(email, password);

      state = state.copyWith(isLoading: false);
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }


  // Future<bool> verifyOtp(String otp) async {
  //   if (state.challengeToken == null) {
  //     print("ERROR: Challenge Token is null!");
  //     return false;
  //   }
  //
  //   state = state.copyWith(isLoading: true);
  //   try {
  //     final successData = await _repository.verifyMfaChallenge(
  //       challengeToken: state.challengeToken!,
  //       otp: otp,
  //     );
  //     print("===== VERIFY OTP RESPONSE =====");
  //     print("Access Token: ${successData.accessToken}");
  //     print("User Name: ${successData.fullName}");
  //     print("Allowed Modules: ${successData.allowedModules}");
  //     print("===============================");
  //
  //     await _tokenService.saveToken(successData.accessToken);
  //
  //     state = state.copyWith(isLoading: false);
  //     return true;
  //   } catch (e) {
  //     state = state.copyWith(isLoading: false, error: e.toString());
  //     return false;
  //   }
  // }

  Future<void> logoutUser(BuildContext context) async {
    state = state.copyWith(isLoading: true);
    try {
      String? token = await _tokenService.getToken();
      if (token != null) {
        await _repository.logout(token);
      }


      await _tokenService.deleteToken();

      state = AuthState();


      if (context.mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const LoginPage()),
              (route) => false,
        );
      }
    } catch (e) {
      print("LOGOUT ERROR: $e");

      await _tokenService.deleteToken();
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
            (route) => false,
      );
    }
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(
    ref.watch(authRepositoryProvider),
    ref.watch(tokenServiceProvider),
  );
});