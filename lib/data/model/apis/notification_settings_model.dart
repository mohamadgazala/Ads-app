class NotificationSettingsModel {
  bool messages;
  bool adStatus;
  bool marketing;

  NotificationSettingsModel({
    this.messages = false,
    this.adStatus = false,
    this.marketing = false,
  });

  factory NotificationSettingsModel.fromJson(Map<String, dynamic> json) {
    return NotificationSettingsModel(
      messages: json['messages'] ?? false,
      adStatus: json['ad_status'] ?? false,
      marketing: json['marketing'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'messages': messages,
      'ad_status': adStatus,
      'marketing': marketing,
    };
  }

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
