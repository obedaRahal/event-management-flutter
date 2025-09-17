// // ignore_for_file: unnecessary_this, unnecessary_new, prefer_collection_literals

// class LocationStatisticModel {
//   int? i1;
//   int? i2;
//   int? i3;
//   int? i4;
//   int? i5;
//   num? totalRatings;
//   num? averageRating;
//   String? ratingMessage;
//   int? value;

//   LocationStatisticModel(
//       {this.i1,
//       this.i2,
//       this.i3,
//       this.i4,
//       this.i5,
//       this.totalRatings,
//       this.averageRating,
//       this.ratingMessage,
//       this.value});

//   LocationStatisticModel.fromJson(Map<String, dynamic> json) {
//     i1 = json['1'];
//     i2 = json['2'];
//     i3 = json['3'];
//     i4 = json['4'];
//     i5 = json['5'];
//     totalRatings = json['total_ratings'];
//     averageRating = json['average_rating'];
//     ratingMessage = json['rating_message'];
//     value = json['value'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['1'] = this.i1;
//     data['2'] = this.i2;
//     data['3'] = this.i3;
//     data['4'] = this.i4;
//     data['5'] = this.i5;
//     data['total_ratings'] = this.totalRatings;
//     data['average_rating'] = this.averageRating;
//     data['rating_message'] = this.ratingMessage;
//     data['value'] = this.value;
//     return data;
//   }
// }


class LocationStatisticModel {
  num? i1;
  num? i2;
  num? i3;
  num? i4;
  num? i5;
  num? totalRatings;
  num? averageRating;
  String? ratingMessage;
  int? value;

  LocationStatisticModel(
      {this.i1,
      this.i2,
      this.i3,
      this.i4,
      this.i5,
      this.totalRatings,
      this.averageRating,
      this.ratingMessage,
      this.value});

  LocationStatisticModel.fromJson(Map<String, dynamic> json) {
    i1 = json['1'];
    i2 = json['2'];
    i3 = json['3'];
    i4 = json['4'];
    i5 = json['5'];
    totalRatings = json['total_ratings'];
    averageRating = json['average_rating'];
    ratingMessage = json['rating_message'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['1'] = this.i1;
    data['2'] = this.i2;
    data['3'] = this.i3;
    data['4'] = this.i4;
    data['5'] = this.i5;
    data['total_ratings'] = this.totalRatings;
    data['average_rating'] = this.averageRating;
    data['rating_message'] = this.ratingMessage;
    data['value'] = this.value;
    return data;
  }
}
