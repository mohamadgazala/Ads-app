class NotificationModel {
  String? notifctionType;
  String? title;
  String? text;



  NotificationModel({this.notifctionType, this.title, this.text});

  NotificationModel.fromJson(Map<String, dynamic> json) {
    notifctionType = json['notification_type'];
    title = json['title'];
    text = json['text'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['notification_type'] = this.notifctionType;
    data['title'] = this.title;
    data['text'] = this.text;

    return data;
  }
}
