class UpdateMeRequestModel {
  final String? fullName;
  final String? email;
  final String? phone;

  const UpdateMeRequestModel({this.fullName, this.email, this.phone});

  Map<String, dynamic> toJson() => {
    if (fullName != null) 'full_name': fullName,
    if (email != null) 'email': email,
    if (phone != null) 'phone': phone,
  };
}
