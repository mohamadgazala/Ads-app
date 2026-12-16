class NotificationSettingsModel {
  final bool messages;
  final bool adStatus;
  final bool marketing;

  const NotificationSettingsModel({
    this.messages = false,
    this.adStatus = false,
    this.marketing = false,
  });

  factory NotificationSettingsModel.fromJson(Map<String, dynamic> json) {
    return NotificationSettingsModel(
      messages: (json['messages'] as bool?) ?? false,
      adStatus: (json['ad_status'] as bool?) ?? false,
      marketing: (json['marketing'] as bool?) ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    'messages': messages,
    'ad_status': adStatus,
    'marketing': marketing,
  };

  NotificationSettingsModel copyWith({
    bool? messages,
    bool? adStatus,
    bool? marketing,
  }) {
    return NotificationSettingsModel(
      messages: messages ?? this.messages,
      adStatus: adStatus ?? this.adStatus,
      marketing: marketing ?? this.marketing,
    );
  }
}
