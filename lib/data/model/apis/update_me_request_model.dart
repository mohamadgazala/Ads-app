class UpdateMeRequestModel {
  String? fullName;
  String? email;
  String? phone;

  UpdateMeRequestModel({this.fullName, this.email, this.phone});

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (fullName != null) data['full_name'] = fullName;
    if (email != null) data['email'] = email;
    if (phone != null) data['phone'] = phone;
    return data;
  }
}
