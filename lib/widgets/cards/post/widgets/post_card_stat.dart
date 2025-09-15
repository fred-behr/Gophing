import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gophing/consts/design.dart';
import 'package:gophing/widgets/custom_button.dart';

class PostCardStat extends StatelessWidget {
  final IconData icon;
  final String value;
  final Function onPressed;
  final double? iconSize;
  final Color? iconColor;
  const PostCardStat({
    super.key,
    required this.icon,
    required this.value,
    required this.onPressed,
    this.iconSize,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 8.0),
      child: CustomButton(
        onPressed: () {
          HapticFeedback.lightImpact();
          onPressed();
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: iconSize ?? 18,
              color: iconColor ?? Colors.white70,
            ),
            const SizedBox(width: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 13,
                color: Colors.white70,
              ),
            )
          ],
        ),
      ),
    );
  }
}
