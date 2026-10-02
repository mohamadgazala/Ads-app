class ResetPasswordRequestModel {
  String? email;
  String? code;
  String? newPassword;
  String? newPasswordConfirmation;

  ResetPasswordRequestModel({
    this.email,
    this.code,
    this.newPassword,
    this.newPasswordConfirmation,
  });

  ResetPasswordRequestModel.fromJson(Map<String, dynamic> json) {
    email = json['email'];
    code = json['code'];
    newPassword = json['new_password'];
    newPasswordConfirmation = json['new_password_confirmation'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['email'] = this.email;
    data['code'] = this.code;
    data['new_password'] = this.newPassword;
    data['new_password_confirmation'] = this.newPasswordConfirmation;
    return data;
  }
}
