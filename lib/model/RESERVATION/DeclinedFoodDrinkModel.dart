// ignore_for_file: unnecessary_new, prefer_collection_literals, unnecessary_this, file_names

class DeclinedFoodDrinkModel {
  List<Food>? food;
  List<Drink>? drink;

  DeclinedFoodDrinkModel({this.food, this.drink});

  DeclinedFoodDrinkModel.fromJson(Map<String, dynamic> json) {
    if (json['food'] != null) {
      food = <Food>[];
      json['food'].forEach((v) {
        food!.add(new Food.fromJson(v));
      });
    }
    if (json['drink'] != null) {
      drink = <Drink>[];
      json['drink'].forEach((v) {
        drink!.add(new Drink.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.food != null) {
      data['food'] = this.food!.map((v) => v.toJson()).toList();
    }
    if (this.drink != null) {
      data['drink'] = this.drink!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Food {
  int? id;
  String? name;
  String? picture;

  Food({this.id, this.name, this.picture});

  Food.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    picture = json['picture'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['picture'] = this.picture;
    return data;
  }
}


class Drink {
  int? id;
  String? name;
  String? picture;

  Drink({this.id, this.name, this.picture});

  Drink.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    picture = json['picture'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['picture'] = this.picture;
    return data;
  }
}