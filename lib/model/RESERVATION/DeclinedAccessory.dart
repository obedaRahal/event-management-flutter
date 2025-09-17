// ignore_for_file: unnecessary_new, prefer_collection_literals, unnecessary_this, file_names

class DeclinedAccessoryModel {
  int? id;
  String? name;
  String? picture;

  DeclinedAccessoryModel({this.id, this.name, this.picture});

  DeclinedAccessoryModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    picture = json['picture'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['picture'] = this.picture;
    return data;
  }
}