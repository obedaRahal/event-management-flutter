// ignore_for_file: unnecessary_new, prefer_collection_literals, unnecessary_this, file_names

class OrderReservationSortedModel {
  int? id;
  String? name;
  String? date;
  String? startTime;
  String? endTime;
  String? verified;
  String? logo;
  String? days;
  String? time;
  String? icon;
  String? color;
  String? event;

  OrderReservationSortedModel(
      {this.id,
      this.name,
      this.date,
      this.startTime,
      this.endTime,
      this.verified,
      this.logo,
      this.days,
      this.time,
      this.icon,
      this.color,
      this.event});

  OrderReservationSortedModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    date = json['date'];
    startTime = json['start_time'];
    endTime = json['end_time'];
    verified = json['verified'];
    logo = json['logo'];
    days = json['days'];
    time = json['time'];
    icon = json['icon'];
    color = json['color'];
    event = json['event'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['date'] = this.date;
    data['start_time'] = this.startTime;
    data['end_time'] = this.endTime;
    data['verified'] = this.verified;
    data['logo'] = this.logo;
    data['days'] = this.days;
    data['time'] = this.time;
    data['icon'] = this.icon;
    data['color'] = this.color;
    data['event'] = this.event;
    return data;
  }
}