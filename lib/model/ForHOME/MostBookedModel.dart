// ignore_for_file: unnecessary_this, unnecessary_new, prefer_collection_literals, file_names

class MostBookedModel {
  String? name;
  String? picture;
  int? reservationsCount;

  MostBookedModel({this.name, this.picture, this.reservationsCount});

  MostBookedModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    picture = json['picture'];
    reservationsCount = json['reservations_count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['picture'] = this.picture;
    data['reservations_count'] = this.reservationsCount;
    return data;
  }
}