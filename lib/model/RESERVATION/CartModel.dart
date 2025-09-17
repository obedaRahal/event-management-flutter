// ignore_for_file: unnecessary_this, unnecessary_new, prefer_collection_literals

class CartModel {
  int? id;
  String? name;
  String? price;
  String? picture;
  int? numOfItem;
  int? quantity;
  String? type;

  CartModel(
      {this.id,
      this.name,
      this.price,
      this.picture,
      this.numOfItem,
      this.type,
      this.quantity = 1});

  CartModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    price = json['price'];
    picture = json['picture'];
    quantity = json['quantity'] ?? 1;  // Ensure default quantity is 1
    numOfItem=json['numOfItem'] ?? 0;
    type=json['type'] ?? 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['price'] = this.price;
    data['picture'] = this.picture;
    data['quantity'] = this.quantity;
    data['numOfItem'] = this.numOfItem;
    data['type'] = this.type;
    return data;
  }
}
