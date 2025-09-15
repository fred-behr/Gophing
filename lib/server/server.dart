import 'package:gophing/models/post.dart';
import 'package:gophing/models/user.dart';

abstract class Server {
  Future<User> getUser();
  Future<List<Post>> getPosts();
  Future initialize();
}