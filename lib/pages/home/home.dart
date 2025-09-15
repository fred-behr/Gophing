import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gophing/consts/design.dart';
import 'package:gophing/pages/home/widgets/app_bar_notifications_button.dart';
import 'package:gophing/pages/home/widgets/home_post_list.dart';
import 'package:gophing/pages/home/widgets/segment_selector.dart';
import 'package:gophing/widgets/user_avatar.dart';
import 'dart:io' show Platform;
import '../../models/user.dart';
import '../../server/server.dart';
import '../../widgets/native_app_bar.dart';

class Home extends StatefulWidget {
  final Function() onPushProfile;
  final Server server;
  final User user;
  const Home({
    super.key,
    required this.onPushProfile,
    required this.server,
    required this.user,
  });

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  HomeSegments selectedSegment = HomeSegments.forYou;

  void onValueChanged(HomeSegments? value) {
    if (value == null) return;
    setState(() => selectedSegment = value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: NativeAppBar(
        title: "",
        leading: UserAvatar(onPressed: widget.onPushProfile, size: 32, user: widget.user),
        actions: [AppBarNotificationsButton(onPressed: () {})],
        titleReplacement: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              "assets/images/app_icon.png",
              height: 28,
              fit: BoxFit.fitHeight,
            ),
            const SizedBox(width: 8),
            Text(
              "Gophing",
              style: TextStyle(color: Colors.white),
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        shape: Platform.isIOS? const CircleBorder() : null,
        backgroundColor: primaryColor,
        child: Icon(
          Platform.isIOS? CupertinoIcons.add : Icons.add,
          color: Colors.black,
        ),
      ),
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.only(bottom: standardSpacing),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    width: 1,
                    color: Colors.white12
                  ),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: standardSpacing),
                  SegmentSelector(
                    selectedSegment: selectedSegment,
                    onValueChanged: onValueChanged,
                  ),
                ],
              ),
            ),
            Expanded(child: HomePostList(server: widget.server)),
          ],
        ),
      ),
    );
  }
}
