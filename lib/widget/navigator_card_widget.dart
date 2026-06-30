import 'package:flutter/material.dart';

class NavigatorCardWidget extends StatelessWidget {
  final String title;
  final Icon icon;
  final Widget page;

  const NavigatorCardWidget({
    super.key,
    required this.title,
    required this.icon,
    required this.page,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => page));
      },
      style: ElevatedButton.styleFrom(
        splashFactory: InkSplash.splashFactory,
        padding: EdgeInsets.all(10),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1.8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(14),
        ),
        iconSize: 40,
        textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [icon, SizedBox(height: 10), Text(title)],
      ),
    );
  }
}
