import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gophing/consts/design.dart';
import 'dart:io' show Platform;
import '../models/main_pages.dart';

class BottomNavBar extends StatelessWidget {
  final MainPages currentPage;
  final Function(MainPages) onPageChanged;
  const BottomNavBar({
    super.key,
    required this.currentPage,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    final List<BottomNavigationBarItem> items = [
      BottomNavigationBarItem(
        icon: Icon(Platform.isIOS? CupertinoIcons.home : Icons.home_outlined),
        label: "Home",
      ),
      BottomNavigationBarItem(
        icon: Icon(Platform.isIOS? CupertinoIcons.search : Icons.search_outlined),
        label: "Search",
      ),
      BottomNavigationBarItem(
        icon: Icon(Platform.isIOS? CupertinoIcons.conversation_bubble : Icons.message_outlined),
        label: "Messages",
      ),
      BottomNavigationBarItem(
        icon: Icon(Platform.isIOS? CupertinoIcons.profile_circled : Icons.person_outline),
        label: "Profile",
      ),
    ];
    if (Platform.isIOS) {
      return CupertinoTabBar(
        iconSize: 24,
        currentIndex: MainPages.values.indexWhere((e) => e == currentPage),
        backgroundColor: Colors.black,
        activeColor: primaryColor,
        inactiveColor: Colors.white54,
        onTap: (int page) {
          HapticFeedback.lightImpact();
          onPageChanged(MainPages.values[page]);
        },
        items: items,
      );
    }
    return BottomNavigationBar(
      iconSize: 24,
      selectedLabelStyle: TextStyle(fontSize: 12, color: Theme.of(context).colorScheme.primary),
      unselectedLabelStyle: TextStyle(fontSize: 12, color: Colors.black54),
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.black,
      currentIndex: MainPages.values.indexWhere((e) => e == currentPage),
      onTap: (int page) {
        HapticFeedback.lightImpact();
        onPageChanged(MainPages.values[page]);
      },
      items: items,
    );
  }
}
