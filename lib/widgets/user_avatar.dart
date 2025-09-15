import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gophing/models/user.dart';

import 'custom_button.dart';

class UserAvatar extends StatelessWidget {
  final User user;
  final double size;
  final Function() onPressed;
  const UserAvatar({
    super.key,
    required this.user,
    required this.size,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      onPressed: () {
        HapticFeedback.lightImpact();
        onPressed();
      },
      child: user.avatarURL == null? Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.circular(size / 2),
        ),
        child: Icon(
          Icons.person,
          size: size / 2,
          color: Colors.white,
        ),
      ) : ClipRRect(
        borderRadius: BorderRadius.circular(size / 2),
        child: Image.network(
          user.avatarURL!,
          width: size,
          height: size,
          fit: BoxFit.fitHeight,
        ),
      ),
    );
  }
}
