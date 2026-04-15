// class LoginResponse {
//   final bool mfaRequired;
//   final String? challengeToken;
//   final String? message;
//   final List<String>? deliveryChannels;
//
//   LoginResponse({
//     required this.mfaRequired,
//     this.challengeToken,
//     this.message,
//     this.deliveryChannels,
//   });
//
//   factory LoginResponse.fromJson(Map<String, dynamic> json) {
//     return LoginResponse(
//       mfaRequired: json['mfa_required'] ?? false,
//       challengeToken: json['challenge_token'],
//       message: json['message'],
//       deliveryChannels: json['delivery_channels'] != null
//           ? List<String>.from(json['delivery_channels'])
//           : null,
//     );
//   }
// }

class LoginResponse {
  final String token;

  LoginResponse({required this.token});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: json['data']['token'],
    );
  }
}