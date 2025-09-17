// ignore_for_file: unnecessary_new, prefer_collection_literals, unnecessary_this, file_names

class NotificationModel {
  int? id;
  String? title;
  String? message;
  String? time;
  String? adminPicture;

  NotificationModel(
      {this.id, this.title, this.message, this.time, this.adminPicture});

  NotificationModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    message = json['message'];
    time = json['time'];
    adminPicture = json['admin_picture'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['message'] = this.message;
    data['time'] = this.time;
    data['admin_picture'] = this.adminPicture;
    return data;
  }
}