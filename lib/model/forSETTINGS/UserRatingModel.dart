// ignore_for_file: unnecessary_new, prefer_collection_literals, unnecessary_this

class UserRatingModel {
  int? id;
  double? rate;

  UserRatingModel({this.id, this.rate});

  UserRatingModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    rate = (json['rate'] is int) ? (json['rate'] as int).toDouble() : json['rate'] as double?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['rate'] = this.rate;
    return data;
  }
}