import 'package:flutter/cupertino.dart';
import 'dart:io' show Platform;

import 'custom_button.dart';

class CustomTextButton extends StatelessWidget {
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final Function() onPressed;
  final EdgeInsets? padding;
  final String text;
  final TextStyle? style;
  const CustomTextButton({
    super.key,
    this.backgroundColor,
    this.borderRadius,
    this.padding,
    required this.onPressed,
    required this.text,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return CupertinoButton(
        onPressed: onPressed,
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Center(
          child: Text(
            text,
            style: style,
          ),
        ),
      );
    }
    return CustomButton(
      backgroundColor: backgroundColor,
      borderRadius: borderRadius,
      padding: padding,
      onPressed: onPressed,
      child: Center(
        child: Text(
          text,
          style: style,
        ),
      ),
    );
  }
}
