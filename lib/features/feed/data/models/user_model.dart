
class UserModel {
  final int id;
  final String name;
  UserModel({required this.id, required this.name});

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id'] as int,
    name: json['name'] as String,
  );
}
