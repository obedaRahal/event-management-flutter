// ignore_for_file: unnecessary_this, unnecessary_new, prefer_collection_literals

class AllLocationsModel {
  int? id;
  String? name;
  String? governorate;
  String? openTime;
  String? closeTime;
  int? capacity;
  String? logo;
  int? maintenance;

  AllLocationsModel(
      {this.id,
      this.name,
      this.governorate,
      this.openTime,
      this.closeTime,
      this.capacity,
      this.logo,
      this.maintenance});

  AllLocationsModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    governorate = json['governorate'];
    openTime = json['open_time'];
    closeTime = json['close_time'];
    capacity = json['capacity'];
    logo = json['logo'];
    maintenance = json['maintenance'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['governorate'] = this.governorate;
    data['open_time'] = this.openTime;
    data['close_time'] = this.closeTime;
    data['capacity'] = this.capacity;
    data['maintenance'] = this.maintenance;
    return data;
  }
}