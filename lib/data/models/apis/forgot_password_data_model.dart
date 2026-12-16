class ForgotPasswordDataModel {
  String? message;
  int? resendAfterSeconds;
  String? devCode;

  ForgotPasswordDataModel({
    this.message,
    this.resendAfterSeconds,
    this.devCode,
  });

  ForgotPasswordDataModel.fromJson(Map<String, dynamic> json) {
    message = json['message'] as String?;
    resendAfterSeconds = json['resend_after_seconds'] as int?;
    devCode = json['dev_code'] as String?;
  }
}
