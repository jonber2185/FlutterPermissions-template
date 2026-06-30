import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notification/screen/bio_auth_screen.dart';
import 'package:notification/screen/calendar_screen.dart';
import 'package:notification/screen/location_screen.dart';
import 'package:notification/screen/notification_screen.dart';
import 'package:notification/widget/navigator_card_widget.dart';

class HomeScreen extends StatelessWidget {
  final List<({String title, Icon icon, Widget page})> permissionList = [
    (
      title: "notification",
      icon: Icon(Icons.notifications_active_outlined),
      page: NotificationScreen(),
    ),
    (
      title: "calendar",
      icon: Icon(CupertinoIcons.calendar_today),
      page: CalendarScreen(),
    ),
    (
      title: "location",
      icon: Icon(Icons.location_on_outlined),
      page: LocationScreen(),
    ),
    (
      title: "bio auth",
      icon: Icon(CupertinoIcons.lock_circle),
      page: BioAuthScreen(),
    ),
  ];

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: GridView.builder(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 1 / 1,
        ),
        itemCount: permissionList.length,
        itemBuilder: (context, index) {
          return NavigatorCardWidget(
            title: permissionList[index].title,
            icon: permissionList[index].icon,
            page: permissionList[index].page,
          );
        },
      ),
    );
  }
}
