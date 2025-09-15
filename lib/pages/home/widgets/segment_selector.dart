import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'dart:io' show Platform;

import 'package:gophing/consts/design.dart';

enum HomeSegments {
  forYou, following
}

class SegmentSelector extends StatelessWidget {
  final HomeSegments selectedSegment;
  final Function(HomeSegments?) onValueChanged;
  const SegmentSelector({
    super.key,
    required this.selectedSegment,
    required this.onValueChanged,
  });

  @override
  Widget build(BuildContext context) {
    Map<HomeSegments, Widget> children = {
      HomeSegments.forYou: Text(
        "For You",
        style: TextStyle(
          color: selectedSegment == HomeSegments.forYou ? Colors.black : Colors.white30,
        ),
      ),
      HomeSegments.following: Text(
        "Following",
        style: TextStyle(
          color: selectedSegment == HomeSegments.following ? Colors.black : Colors.white30,
        ),
      ),
    };
    if (Platform.isIOS) {
      return SizedBox(
        width: MediaQuery.of(context).size.width - standardSpacing*2,
        child: CupertinoSlidingSegmentedControl<HomeSegments>(
          children: children,
          onValueChanged: onValueChanged,
          groupValue: selectedSegment,
        ),
      );
    }
    return const Placeholder();
  }
}
