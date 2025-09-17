// ignore: file_names
// ignore_for_file: unnecessary_new, prefer_collection_literals, unnecessary_this

class StepsOfFoDrAccModel {
  int? id;
  String? name;
  String? logo;
  int? number;
  String? color;

  StepsOfFoDrAccModel({this.id, this.name, this.logo, this.number, this.color});

  StepsOfFoDrAccModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    logo = json['logo'];
    number = json['number'];
    color = json['color'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['logo'] = this.logo;
    data['number'] = this.number;
    data['color'] = this.color;
    return data;
  }
}