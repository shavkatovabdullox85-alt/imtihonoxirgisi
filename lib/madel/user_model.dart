class User {
  final String id;
  final String username;
  final String email;
  final String? avatar;
  final String? userId;

  User({
    required this.id,
    required this.username,
    required this.email,
    this.avatar,
    this.userId,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      avatar: json['avatar'],
      userId: json['user_id'],
    );
  }
}
