// ignore_for_file: unnecessary_new, prefer_collection_literals, unnecessary_this, non_constant_identifier_names

import 'dart:convert';

class GeneralEventModel {
  int? id;
  String? date;
  String? verified;
  String? startTime;
  String? endTime;
  String? picture1;
  String? picture2;
  String? picture3;
  String? days;
  String? time;
  bool? status;
  String? num_people_joined;
  String? photo_1;
  String? photo_2;
  String? photo_3;
  int? location_id;

  GeneralEventModel(
      {this.id,
      this.date,
      this.verified,
      this.startTime,
      this.endTime,
      this.picture1,
      this.picture2,
      this.picture3,
      this.days,
      this.time,
      this.status,
      this.num_people_joined,
      this.photo_1,
      this.photo_2,
      this.photo_3,
      this.location_id});

  GeneralEventModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    date = json['date'];
    verified = json['verified'];
    startTime = json['start_time'];
    endTime = json['end_time'];
    picture1 = json['picture_1'];
    picture2 = json['picture_2'];
    picture3 = json['picture_3'];
    days = json['days'];
    time = json['time'];
     if (json['status'] is String) {
      status = json['status'].toLowerCase() == 'true';
    } else if (json['status'] is bool) {
      status = json['status'];
    } else {
      status = null; // or set a default value
    }
    num_people_joined = json['num_people_joined'];
    photo_1 = json['photo_1'];
    photo_2 = json['photo_2'];
    photo_3 = json['photo_3'];
    location_id = json['location_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['date'] = this.date;
    data['verified'] = this.verified;
    data['start_time'] = this.startTime;
    data['end_time'] = this.endTime;
    data['picture_1'] = this.picture1;
    data['picture_2'] = this.picture2;
    data['picture_3'] = this.picture3;
    data['days'] = this.days;
    data['time'] = this.time;
    data['status'] = this.status;
   
    data['num_people_joined'] = this.num_people_joined;
    data['location_id'] = this.location_id;
    return data;
  }
}
