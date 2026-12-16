class ResetPasswordRequestModel {
  final String email;
  final String code;
  final String newPassword;
  final String newPasswordConfirmation;

  const ResetPasswordRequestModel({
    required this.email,
    required this.code,
    required this.newPassword,
    required this.newPasswordConfirmation,
  });

  Map<String, dynamic> toJson() => {
    'email': email,
    'code': code,
    'new_password': newPassword,
    'new_password_confirmation': newPasswordConfirmation,
  };
}
