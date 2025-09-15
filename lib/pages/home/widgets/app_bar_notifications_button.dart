import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gophing/consts/design.dart';
import '../../../widgets/custom_icon_button.dart';
import 'dart:io' show Platform;

class AppBarNotificationsButton extends StatelessWidget {
  final Function() onPressed;
  const AppBarNotificationsButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return CustomIconButton(
      onPressed: onPressed,
      padding: EdgeInsets.all(12),
      icon: Platform.isIOS? CupertinoIcons.bell : Icons.notifications_none_outlined,
      iconColor: primaryColor,
      iconSize: 24,
    );
  }
}
