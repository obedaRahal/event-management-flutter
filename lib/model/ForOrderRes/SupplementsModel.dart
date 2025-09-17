// ignore_for_file: unnecessary_new, prefer_collection_literals, unnecessary_this, file_names

class SupplementsModel {
  int? id;
  String? name;
  String? price;
  String? picture;
  String? description;
  String? countryOfOrigin;
  String? category;
  String? total_price;
  int? quantity;

  SupplementsModel(
      {this.id,
      this.name,
      this.price,
      this.picture,
      this.description,
      this.countryOfOrigin,
      this.category,
      this.quantity,
      this.total_price});

  SupplementsModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    //price = json['price'];
        price = json['price']?.toString(); // Convert to String if it's an int

    picture = json['picture'];
    total_price = json['total_price'];
    description = json['description'];
    countryOfOrigin = json['country_of_origin'];
    category = json['category'];
    quantity = json['quantity'] is String
        ? int.tryParse(json['quantity'])
        : json['quantity'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['price'] = this.price;
    data['picture'] = this.picture;
    data['description'] = this.description;
    data['country_of_origin'] = this.countryOfOrigin;
    data['category'] = this.category;
    data['quantity'] = this.quantity;
    data['total_price'] = this.total_price;
    return data;
  }
}
