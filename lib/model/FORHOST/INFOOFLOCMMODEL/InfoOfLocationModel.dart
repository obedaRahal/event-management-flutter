// ignore_for_file: unnecessary_this, prefer_collection_literals, unnecessary_new, unnecessary_question_mark, file_names, prefer_void_to_null, non_constant_identifier_names

class InfoOfLocationModel {
  int? id;
  String? name;
  String? governorate;
  String? address;
  int? capacity;
  String? openTime;
  String? closeTime;
  String? reservationPrice;
  double? xPosition;
  double? yPosition;
  String? logo;
  String? picture1;
  String? picture2;
  String? picture3;
  String? adminName;
  String? adminEmail;
  String? adminPhoneNumber;
  bool? is_favorite;

  InfoOfLocationModel(
      {this.id,
      this.name,
      this.governorate,
      this.address,
      this.capacity,
      this.openTime,
      this.closeTime,
      this.reservationPrice,
      this.xPosition,
      this.yPosition,
      this.logo,
      this.picture1,
      this.picture2,
      this.picture3,
      this.adminName,
      this.adminEmail,
      this.adminPhoneNumber,
      this.is_favorite});

  InfoOfLocationModel.fromJson(Map<String, dynamic> json) {
    id = json['id']?? '0';
    name = json['name'];
    governorate = json['governorate'];
    address = json['address'];
    capacity = json['capacity'];
    openTime = json['open_time'];
    closeTime = json['close_time'];
    reservationPrice = json['reservation_price'];
    // reservationPrice = json['reservation_price'] != null 
    //   ? int.tryParse(json['reservation_price'].toString()) 
    //   : 0;
    xPosition = json['x_position'];
    yPosition = json['y_position'];
    logo = json['logo'];
    picture1 = json['picture1'];
    picture2 = json['picture2'];
    picture3 = json['picture3'];
    adminName = json['admin_name'];
    adminEmail = json['admin_email'];
    adminPhoneNumber = json['admin_phone_number'];
    is_favorite = json['is_favorite'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['governorate'] = this.governorate;
    data['address'] = this.address;
    data['capacity'] = this.capacity;
    data['open_time'] = this.openTime;
    data['close_time'] = this.closeTime;
    data['reservation_price'] = this.reservationPrice;
    data['x_position'] = this.xPosition;
    data['y_position'] = this.yPosition;
    data['logo'] = this.logo;
    data['picture1'] = this.picture1;
    data['picture2'] = this.picture2;
    data['picture3'] = this.picture3;
    data['admin_name'] = this.adminName;
    data['admin_email'] = this.adminEmail;
    data['admin_phone_number'] = this.adminPhoneNumber;
    data['is_favorite'] = this.is_favorite;
    return data;
  }
}