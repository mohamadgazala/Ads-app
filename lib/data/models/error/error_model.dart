class ErrorModel {
  String? key;
  String? message;

  ErrorModel({this.key, this.message});

  ErrorModel.fromJson(Map<String, dynamic> json) {
    key = json['key'] as String?;
    message = json['message'] as String?;
  }

  Map<String, dynamic> toJson() => {'key': key, 'message': message};
}
