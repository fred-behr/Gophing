import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gophing/consts/design.dart';
import 'package:gophing/models/post.dart';
import 'package:gophing/widgets/cards/post/widgets/post_card_stat.dart';
import 'package:gophing/widgets/user_avatar.dart';

class PostCard extends StatelessWidget {
  final Post post;
  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UserAvatar(
          user: post.user,
          size: 50,
          onPressed: () {
            HapticFeedback.lightImpact();
          },
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsetsDirectional.only(start: standardSpacing),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      post.user.username,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      post.createdAt.toString(),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white54,
                      ),
                    ),
                  ],
                ),
                Text(
                  post.content,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                  maxLines: 6,
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                ),
                Row(
                  children: [
                    PostCardStat(
                      icon: post.getVotes().isNegative? Icons.arrow_drop_down_outlined : Icons.arrow_drop_up_outlined,
                      value: post.getVotes().toString(),
                      onPressed: () {},
                      iconSize: 24,
                      iconColor: post.getVotes().isNegative? Colors.red : Colors.green,
                    ),
                    PostCardStat(
                      icon: Icons.mode_comment_outlined,
                      value: post.comments.toString(),
                      onPressed: () {},
                    ),
                    PostCardStat(
                      icon: Icons.remove_red_eye_outlined,
                      value: post.views.toString(),
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
