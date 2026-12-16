class UserModel {
  String? id;
  String? role;
  String? fullName;
  String? email;
  String? phone;
  String? avatarUrl;
  String? provider;
  bool? isVerified;
  String? locale;
  bool? darkMode;
  String? createdAt;

  UserModel({
    this.id,
    this.role,
    this.fullName,
    this.email,
    this.phone,
    this.avatarUrl,
    this.provider,
    this.isVerified,
    this.locale,
    this.darkMode,
    this.createdAt,
  });

  UserModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] as String?;
    role = json['role'] as String?;
    fullName = json['full_name'] as String?;
    email = json['email'] as String?;
    phone = json['phone'] as String?;
    avatarUrl = json['avatar_url'] as String?;
    provider = json['provider'] as String?;
    isVerified = json['is_verified'] as bool?;
    locale = json['locale'] as String?;
    darkMode = json['dark_mode'] as bool?;
    createdAt = json['created_at'] as String?;
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'role': role,
    'full_name': fullName,
    'email': email,
    'phone': phone,
    'avatar_url': avatarUrl,
    'provider': provider,
    'is_verified': isVerified,
    'locale': locale,
    'dark_mode': darkMode,
    'created_at': createdAt,
  };
}
