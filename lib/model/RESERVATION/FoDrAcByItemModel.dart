// ignore_for_file: unnecessary_this, unnecessary_new, prefer_collection_literals, non_constant_identifier_names

class FoDrAcByItemModel {
  int? id;
  String? name;
  int? price;
  String? description;
  String? countryOfOrigin;
  String? picture;
  int? numOfItem;
  int? quantity;
  String? currency;
  bool? is_favorite;

  FoDrAcByItemModel(
      {this.id,
      this.name,
      this.price,
      this.description,
      this.countryOfOrigin,
      this.picture,
      this.numOfItem,
      this.currency,
      this.quantity = 1,
      this.is_favorite});

  FoDrAcByItemModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    price = json['price'] is int ? json['price'] : (json['price'] as double?)?.toInt();
    description = json['description'];
    countryOfOrigin = json['country_of_origin'];
    picture = json['picture'];
    quantity = json['quantity'] ?? 1;  // Ensure default quantity is 1
    numOfItem=json['numOfItem'] ?? 0;
    currency=json['currency'] ?? '';
    is_favorite=json['is_favorite'] ?? false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['price'] = this.price;
    data['description'] = this.description;
    data['country_of_origin'] = this.countryOfOrigin;
    data['picture'] = this.picture;
    data['quantity'] = this.quantity;
    data['numOfItem'] = this.numOfItem;
    data['is_favorite'] = this.is_favorite;
    return data;
  }
}
