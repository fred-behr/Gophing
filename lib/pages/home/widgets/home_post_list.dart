import 'package:flutter/material.dart';
import 'package:gophing/consts/design.dart';
import 'package:gophing/models/post.dart';
import 'package:gophing/widgets/cards/post/post_card.dart';

import '../../../server/server.dart';
import '../../loading/native_expanded_loading.dart';

class HomePostList extends StatefulWidget {
  final Server server;
  const HomePostList({super.key, required this.server});

  @override
  State<HomePostList> createState() => _HomePostListState();
}

class _HomePostListState extends State<HomePostList> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Post>>(
      future: widget.server.getPosts(),
      builder: (BuildContext context, AsyncSnapshot<List<Post>> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting || snapshot.data == null) {
          return const Center(child: NativeExpandedLoading(size: 26));
        }
        if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        }
        return ListView.builder(
          padding: EdgeInsets.fromLTRB(standardSpacing, 0, standardSpacing, 64),
          shrinkWrap: true,
          itemCount: snapshot.data!.length, // Cannot be null by this stage
          itemBuilder: (BuildContext context, int index) {
            final Post post = snapshot.data![index];
            return Padding(
              padding: const EdgeInsets.only(top: standardSpacing),
              child: PostCard(post: post),
            );
          },
        );
      },
    );
  }
}
