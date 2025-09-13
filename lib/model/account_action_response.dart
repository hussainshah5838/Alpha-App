class AccountActionResponse {
  final String message;
  final bool emailSent;
  final int otp;

  AccountActionResponse({
    required this.message,
    required this.emailSent,
    required this.otp,
  });

  factory AccountActionResponse.fromJson(Map<String, dynamic> json) {
    return AccountActionResponse(
      message: json['message'] ?? '',
      emailSent: json['emailSent'] ?? false,
      otp: json['otp'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'emailSent': emailSent,
      'otp': otp,
    };
  }
}