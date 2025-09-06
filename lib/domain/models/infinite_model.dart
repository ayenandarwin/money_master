
class InfiniteModel {
  int? nid;
  String? title;
  String? postedDate;
  String? image;
  String? audio;
  String? body;

  InfiniteModel(
      {this.nid,
        this.title,
        this.postedDate,
        this.image,
        this.audio,
        this.body});

  InfiniteModel.fromJson(Map<String, dynamic> json) {
    nid = json['nid'];
    title = json['title'];
    postedDate = json['posted_date'];
    image = json['image'];
    audio = json['audio'];
    body = json['body'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['nid'] = nid;
    data['title'] = title;
    data['posted_date'] = postedDate;
    data['image'] = image;
    data['audio'] = audio;
    data['body'] = body;
    return data;
  }
}