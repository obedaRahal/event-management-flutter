// ignore_for_file: unnecessary_this

class CountForHomeModel {
  int? locationCount;
  int? foodCount;
  int? drinkCount;
  int? accessoryCount;
  int? statusCode;
  int? itemOfCard;

  CountForHomeModel(
      {this.locationCount,
      this.foodCount,
      this.drinkCount,
      this.accessoryCount,
      this.statusCode,
      this.itemOfCard,
      });

  CountForHomeModel.fromJson(Map<String, dynamic> json) {
    locationCount = json['location_count'];
    foodCount = json['food_count'];
    drinkCount = json['drink_count'];
    accessoryCount = json['accessory_count'];
    statusCode = json['status_code'];
    itemOfCard = json['item of cart'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['location_count'] = this.locationCount;
    data['food_count'] = this.foodCount;
    data['drink_count'] = this.drinkCount;
    data['accessory_count'] = this.accessoryCount;
    data['status_code'] = this.statusCode;
    data['item of cart'] = this.itemOfCard;
    return data;
  }
}
