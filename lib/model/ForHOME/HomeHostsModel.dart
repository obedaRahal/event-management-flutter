class HomeHostsModel {
  int? hostId;
  String? eventName;
  String? hostName;
  String? picture;
  String? recommendedFor;

  HomeHostsModel(
      {this.hostId,
      this.eventName,
      this.hostName,
      this.picture,
      this.recommendedFor});

  HomeHostsModel.fromJson(Map<String, dynamic> json) {
    hostId = json['host_id'];
    eventName = json['event_name'];
    hostName = json['host_name'];
    picture = json['picture'];
    recommendedFor = json['recommended_for'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['host_id'] = this.hostId  ;
    data['event_name'] = this.eventName;
    data['host_name'] = this.hostName;
    data['picture'] = this.picture;
    data['recommended_for'] = this.recommendedFor;
    return data;
  }
} 