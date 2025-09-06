class ExpanseDetailData {
  int? id;
  int? amount;
  int? categoryId;
  String? description;
  String? createdAt;
  String? updatedAt;

  ExpanseDetailData({
    this.id,
    this.amount,
    this.categoryId,
    this.description,
    this.createdAt,
    this.updatedAt,
  });

  ExpanseDetailData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    amount = json['amount'];
    categoryId = json['categoryId'];
    description = json['description'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['amount'] = amount;
    data['categoryId'] = categoryId;
    data['description'] = description;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}
