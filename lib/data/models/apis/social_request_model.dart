class SocialRequestModel {
  final String provider;
  final String idToken;

  const SocialRequestModel({required this.provider, required this.idToken});

  Map<String, dynamic> toJson() => {'provider': provider, 'id_token': idToken};
}
