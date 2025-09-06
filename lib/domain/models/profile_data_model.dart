class ProfileData {
  int? id;
  String? name;
  String? phoneNumber;
  String? email;
  String? role;
  int? adminId;
  String? createdAt;
  String? updatedAt;

  ProfileData({
    this.id,
    this.name,
    this.phoneNumber,
    this.email,
    this.role,
    this.adminId,
    this.createdAt,
    this.updatedAt,
  });

  ProfileData.fromJson(Map<String, dynamic> json) {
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
