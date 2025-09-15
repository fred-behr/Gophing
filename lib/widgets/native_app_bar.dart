import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'dart:io' show Platform;
class NativeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Color? backgroundColor;
  final List<Widget>? actions;
  final Widget? leading;
  final String title;
  final Widget? titleReplacement;
  final bool? bottomBorder;
  final Color? textColor;
  final String? previousPageTitle;
  const NativeAppBar({
    super.key,
    this.backgroundColor,
    this.actions,
    this.leading,
    this.titleReplacement,
    required this.title,
    this.bottomBorder = false,
    this.textColor,
    this.previousPageTitle,
  }) : preferredSize = const Size.fromHeight(56);

  @override
  final Size preferredSize;

  void pop(BuildContext context) {
    Navigator.pop(context);
  }

  Color getMaterialBackgroundColor(BuildContext context) {
    Brightness brightness = Theme.of(context).brightness;
    if (brightness == Brightness.light) {
      return backgroundColor ?? Theme.of(context).colorScheme.primary;
    } else {
      return backgroundColor ?? Theme.of(context).scaffoldBackgroundColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return CupertinoNavigationBar(
        backgroundColor: backgroundColor ?? Theme.of(context).appBarTheme.backgroundColor,
        previousPageTitle: previousPageTitle,
        trailing: actions == null? null : Row(mainAxisSize: MainAxisSize.min, children: List.of(actions!)),
        leading: leading,
        border: bottomBorder == true? Border(bottom: BorderSide(color: Theme.of(context).dividerColor, width: 1)) : null,
        middle: titleReplacement ?? Text(
          title,
          style: TextStyle(
            color: textColor ?? Colors.white,
          ),
        ),
      );
    } else {
      return AppBar(
        backgroundColor: getMaterialBackgroundColor(context),
        centerTitle: false,
        elevation: 5.0,
        surfaceTintColor: Colors.transparent,
        actions: actions,
        iconTheme: IconThemeData(
          color: Colors.white,
        ),
        leading: leading,
        title: titleReplacement ?? Text(
          title,
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        bottom: bottomBorder == true? PreferredSize(
          preferredSize: const Size.fromHeight(4.0),
          child: Container(
            color: Theme.of(context).dividerColor,
            height: 1,
          ),
        ) : null,
      ); 
    }
  }
}
