class UserModel {
  final int id;
  final String username;
  final String email;
  final String createdAt;

  const UserModel({
    required this.id,
    required this.username,
    required this.email,
    required this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: int.parse(json['id'].toString()),
    username: json['username']?.toString() ?? '',
    email: json['email']?.toString() ?? '',
    createdAt: json['created_at']?.toString() ?? '',
  );
}
