// ignore_for_file: unnecessary_new, prefer_collection_literals, unnecessary_this, file_names

class BillModel {
  String? food;
  String? drinks;
  String? accessories;
  String? reservationPrice;
  String? reconstructionTax;
  String? totalPrice;

  BillModel(
      {this.food,
      this.drinks,
      this.accessories,
      this.reservationPrice,
      this.reconstructionTax,
      this.totalPrice});

  BillModel.fromJson(Map<String, dynamic> json) {
    food = json['Food'];
    drinks = json['Drinks'];
    accessories = json['accessories'];
    reservationPrice = json['Reservation price'];
    reconstructionTax = json['Reconstruction tax'];
    totalPrice = json['total_price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Food'] = this.food;
    data['Drinks'] = this.drinks;
    data['accessories'] = this.accessories;
    data['Reservation price'] = this.reservationPrice;
    data['Reconstruction tax'] = this.reconstructionTax;
    data['total_price'] = this.totalPrice;
    return data;
  }
}