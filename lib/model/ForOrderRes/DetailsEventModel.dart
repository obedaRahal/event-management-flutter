// ignore_for_file: unnecessary_this, unnecessary_new, prefer_collection_literals, prefer_void_to_null, unnecessary_question_mark

class DetailsEventModel {
  String? invitationType;
  String? description;
  int? numPeopleInvited;
  String? numPeopleJoined;

  DetailsEventModel(
      {this.invitationType,
      this.description,
      this.numPeopleInvited,
      this.numPeopleJoined});

  DetailsEventModel.fromJson(Map<String, dynamic> json) {
    invitationType = json['invitation_type'];
    description = json['description'];
    numPeopleInvited = json['num_people_invited'];
    numPeopleJoined = json['num_people_joined'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['invitation_type'] = this.invitationType;
    data['description'] = this.description;
    data['num_people_invited'] = this.numPeopleInvited;
    data['num_people_joined'] = this.numPeopleJoined;
    return data;
  }
}