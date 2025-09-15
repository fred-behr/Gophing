import 'dart:math';

import 'package:gophing/models/post.dart';
import 'package:gophing/models/user.dart';
import 'package:gophing/server/server.dart';

class LocalTestServer implements Server {
  final Random random = Random();
  final List<User> testUsers = [
    User(
      id: "test1",
      username: "fred_behr",
      email: "frederikbehrens90@gmail.com",
      passwordHash: "passwordHash",
      bio: "Hello there! I'm a software developer, who likes making exciting mobile apps.",
      avatarURL: "https://media.licdn.com/dms/image/v2/D4D03AQGcqYcNRLqabg/profile-displayphoto-shrink_800_800/B4DZXZs9exGkAk-/0/1743114197562?e=1760572800&v=beta&t=lYF2tByBjSA6IJokZO9kefy9UwBp79CGC0xJwpCQRHY",
      createdAt: DateTime.now().subtract(const Duration(days: 60)),
      updatedAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    User(
      id: "test2",
      username: "barry_allen",
      email: "frederikbehrens90@gmail.com",
      passwordHash: "passwordHash",
      bio: "No way, that I am actually Barry Allen.",
      avatarURL: null,
      createdAt: DateTime.now().subtract(const Duration(days: 60)),
      updatedAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    User(
      id: "test3",
      username: "anon_1640",
      email: "frederikbehrens90@gmail.com",
      passwordHash: "passwordHash",
      bio: null,
      avatarURL: null,
      createdAt: DateTime.now().subtract(const Duration(days: 60)),
      updatedAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];

  @override
  Future<User> getUser() async {
    return User(
      id: "test",
      username: "fred_behr",
      email: "frederikbehrens90@gmail.com",
      passwordHash: "passwordHash",
      bio: "Hello there! I'm a software developer, who likes making exciting mobile apps.",
      avatarURL: "https://media.licdn.com/dms/image/v2/D4D03AQGcqYcNRLqabg/profile-displayphoto-shrink_800_800/B4DZXZs9exGkAk-/0/1743114197562?e=1760572800&v=beta&t=lYF2tByBjSA6IJokZO9kefy9UwBp79CGC0xJwpCQRHY",
      createdAt: DateTime.now().subtract(const Duration(days: 60)),
      updatedAt: DateTime.now().subtract(const Duration(days: 2)),
    );
  }

  @override
  Future<List<Post>> getPosts() async {
    await Future.delayed(const Duration(seconds: 1));
    final List<String> contents = [
      "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
      "Pulvinar vivamus fringilla lacus nec metus bibendum egestas. Iaculis massa nisl malesuada lacinia integer nunc posuere. Ut hendrerit semper vel class aptent taciti sociosqu. Ad litora torquent per conubia nostra inceptos himenaeos.",
      "Tempus leo eu aenean sed diam urna tempor. Pulvinar vivamus fringilla lacus nec metus bibendum egestas. Iaculis massa nisl malesuada lacinia integer nunc posuere?",
      "Just gophing around!",
    ];
    return testUsers.map((user) {
      return Post(
        user: user,
        content: contents[random.nextInt(contents.length)],
        createdAt: DateTime.now().subtract(const Duration(minutes: 16)),
        updatedAt: DateTime.now().subtract(const Duration(minutes: 16)),
        image: null,
        upvotes: random.nextInt(100),
        comments: random.nextInt(100),
        downvotes: random.nextInt(100),
        views: random.nextInt(10000),
      );
    }).toList();
  }

  @override
  Future initialize() async =>  await Future.delayed(const Duration(seconds: 1));

}
