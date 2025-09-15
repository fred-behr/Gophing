import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'dart:io' show Platform;

class CustomButton extends StatelessWidget {
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final Function() onPressed;
  final EdgeInsets? padding;
  final bool enforceBackgroundColorIOS;
  final Widget child;
  const CustomButton({
    super.key,
    this.backgroundColor,
    this.borderRadius,
    this.padding,
    required this.onPressed,
    required this.child,
    this.enforceBackgroundColorIOS = false,
  });

  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      if (enforceBackgroundColorIOS) {
        return CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: onPressed,
          child: Container(
            color: backgroundColor,
            child: Padding(
              padding: padding ?? EdgeInsets.zero,
              child: child,
            ),
          ),
        );
      }
      return CupertinoButton(
        padding: padding ?? EdgeInsets.zero,
        onPressed: onPressed,
        child: child,
      );
    }
    return Material(
      color: backgroundColor,
      borderRadius: borderRadius,
      child: InkWell(
        borderRadius: borderRadius,
        onTap: onPressed,
        child: Padding(
          padding: padding ?? EdgeInsets.zero,
          child: child,
        ),
      ),
    );
  }
}
