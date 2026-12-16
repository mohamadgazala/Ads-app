class RegisterRequestModel {
  final String fullName;
  final String email;
  final String password;
  final String passwordConfirmation;

  const RegisterRequestModel({
    required this.fullName,
    required this.email,
    required this.password,
    required this.passwordConfirmation,
  });

  Map<String, dynamic> toJson() => {
    'full_name': fullName,
    'email': email,
    'password': password,
    'password_confirmation': passwordConfirmation,
  };
}
