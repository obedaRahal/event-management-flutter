// ignore_for_file: unnecessary_this, unnecessary_new, prefer_collection_literals, file_names

class ShowUserFeedbackModel {
  int? id;
  String? date;
  String? comment;
  double? rate;

  ShowUserFeedbackModel({this.id, this.date, this.comment, this.rate});

  ShowUserFeedbackModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    date = json['date'];
    comment = json['comment'];
    if (json['rate'] is int) {
      rate = (json['rate'] as int).toDouble();
    } else {
      rate = json['rate'];
    }
    if (json['rate']==500)
    {
      rate=0;
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['date'] = this.date;
    data['comment'] = this.comment;
    data['rate'] = this.rate;
    return data;
  }
}