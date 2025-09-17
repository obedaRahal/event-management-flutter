class CommentAccordingStarModel {
  int? id;
  String? name;
  String? comment;
  double? rate;
  String? date;
  String? profilePicture;

  CommentAccordingStarModel({
    this.id,
    this.name,
    this.comment,
    this.rate,
    this.date,
    this.profilePicture,
  });

  CommentAccordingStarModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    comment = json['comment'];
    // Handle both int and double for rate
    if (json['rate'] is int) {
      rate = (json['rate'] as int).toDouble();
    } else {
      rate = json['rate'];
    }
    if (json['rate']==500)
    {
      rate=0;
    }
    date = json['date'];
    profilePicture = json['profile_picture'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'id': id,
      'name': name,
      'comment': comment,
      'rate': rate,
      'date': date,
      'profile_picture': profilePicture,
    };
    return data;
  }
}
