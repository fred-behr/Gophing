import 'package:gophing/models/user.dart';

class Post {
  final User user;
  final String content;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? image;
  final int upvotes;
  final int comments;
  final int downvotes;
  final int views;

  const Post({
    required this.user,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
    required this.image,
    required this.upvotes,
    required this.comments,
    required this.downvotes,
    required this.views,
  });

  int getVotes() => upvotes - downvotes;

  factory Post.fromJSON(Map<String, dynamic> json) {
    return Post(
      user: User.fromJSON(json["user"]),
      content: json["content"],
      createdAt: DateTime.parse(json["created_at"]),
      updatedAt: DateTime.parse(json["updated_at"]),
      image: json["image"],
      upvotes: json["upvotes"],
      comments: json["comments"],
      downvotes: json["downvotes"],
      views: json["views"],
    );
  }
}