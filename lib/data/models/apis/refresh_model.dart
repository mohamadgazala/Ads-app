class RefreshModel {
  final String refreshToken;

  const RefreshModel({required this.refreshToken});

  Map<String, dynamic> toJson() => {'refresh_token': refreshToken};
}
