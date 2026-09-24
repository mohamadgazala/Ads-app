class RegisterRequestModel {
  final String full_name;
  final String email;
  final String password;
  final String password_confirmation;
  RegisterRequestModel({
    required this.email,
    required this.password,
    required this.full_name,
    required this.password_confirmation,
  });

  Map<String, dynamic> toJson() {
    return {
      'full_name': full_name,
      'email': email,
      'password': password,
      'password_confirmation': password_confirmation,
    };
  }
}
