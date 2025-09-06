class IncomeDetailData {
  int? id;
  int? amount;
  int? userId;
  int? providerId;
  String? description;
  String? createdAt;
  String? updatedAt;
  User? user;

  IncomeDetailData(
      {this.id,
        this.amount,
        this.userId,
        this.providerId,
        this.description,
        this.createdAt,
        this.updatedAt,
        this.user});

  IncomeDetailData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    amount = json['amount'];
    userId = json['userId'];
    providerId = json['providerId'];
    description = json['description'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['amount'] = amount;
    data['userId'] = userId;
    data['providerId'] = providerId;
    data['description'] = description;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    return data;
  }
}

class User {
  int? id;
  String? name;
  String? phoneNumber;
  String? email;
  String? role;
  int? adminId;
  String? createdAt;
  String? updatedAt;

  User(
      {this.id,
        this.name,
        this.phoneNumber,
        this.email,
        this.role,
        this.adminId,
        this.createdAt,
        this.updatedAt});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    phoneNumber = json['phoneNumber'];
    email = json['email'];
    role = json['role'];
    adminId = json['adminId'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['phoneNumber'] = phoneNumber;
    data['email'] = email;
    data['role'] = role;
    data['adminId'] = adminId;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}
