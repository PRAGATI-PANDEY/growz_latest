class AuthSuccessResponse {
  final String accessToken;
  final String tokenType;
  final String fullName;
  final List<String> allowedModules;

  AuthSuccessResponse({
    required this.accessToken,
    required this.tokenType,
    required this.fullName,
    required this.allowedModules,
  });

  factory AuthSuccessResponse.fromJson(Map<String, dynamic> json) {
    return AuthSuccessResponse(
      accessToken: json['access_token'],
      tokenType: json['token_type'],
      fullName: json['user']['full_name'],
      allowedModules: List<String>.from(json['permissions']['allowed_modules']),
    );
  }
}