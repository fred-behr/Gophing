import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'dart:io' show Platform;

class NativeStaticLoading extends StatelessWidget {
  final double size;
  final Color? color;
  const NativeStaticLoading({
    super.key,
    required this.size,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return CupertinoActivityIndicator(radius: size / 2, color: color ?? Colors.white54);
    } else {
      return SizedBox(width: size, height: size, child: CircularProgressIndicator(color: color));
    }
  }
}
