class ForgotPasswordDataModel {
  String? message;
  int? resendAfterSeconds;
  String? devCode;

  ForgotPasswordDataModel(
      {this.message, this.resendAfterSeconds, this.devCode});

  ForgotPasswordDataModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    resendAfterSeconds = json['resend_after_seconds'];
    devCode = json['dev_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['resend_after_seconds'] = this.resendAfterSeconds;
    data['dev_code'] = this.devCode;
    return data;
  }
}
