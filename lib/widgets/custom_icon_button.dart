import 'package:flutter/material.dart';
import 'custom_button.dart';

class CustomIconButton extends StatelessWidget {
  final Color? backgroundColor;
  final Color? iconColor;
  final BorderRadius? borderRadius;
  final Function() onPressed;
  final EdgeInsets? padding;
  final IconData icon;
  final double? iconSize;
  final bool enforceBackgroundColorIOS;
  const CustomIconButton({
    super.key,
    this.backgroundColor,
    this.borderRadius,
    this.padding,
    required this.onPressed,
    required this.icon,
    this.iconSize,
    this.iconColor,
    this.enforceBackgroundColorIOS = false,
  });

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      backgroundColor: backgroundColor,
      borderRadius: borderRadius,
      padding: padding,
      onPressed: onPressed,
      enforceBackgroundColorIOS: enforceBackgroundColorIOS,
      child: Icon(
        icon,
        size: iconSize,
        color: iconColor,
      )
    );
  }
}
