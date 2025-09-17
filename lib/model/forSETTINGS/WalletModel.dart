// ignore_for_file: unnecessary_new, prefer_collection_literals, unnecessary_this, file_names

class WalletModel {
  int? id;
  String? amount;
  String? date;

  WalletModel({this.id, this.amount, this.date});

  WalletModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    amount = json['amount'];
    date = json['date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['amount'] = this.amount;
    data['date'] = this.date;
    return data;
  }
}