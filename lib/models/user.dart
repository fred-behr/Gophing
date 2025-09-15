class User {
  final String id;
  final String username;
  final String email;
  final String passwordHash;
  final String? bio;
  final String? avatarURL;
  final DateTime createdAt;
  final DateTime updatedAt;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.passwordHash,
    required this.bio,
    required this.avatarURL,
    required this.createdAt,
    required this.updatedAt,
  });

  factory User.fromJSON(Map<String, dynamic> json) {
    return User(
      id: json["id"],
      username: json["username"],
      email: json["email"],
      passwordHash: json["password_hash"],
      bio: json["bio"],
      avatarURL: json["avatar_url"],
      createdAt: DateTime.parse(json["created_at"]),
      updatedAt: DateTime.parse(json["updated_at"]),
    );
  }
}