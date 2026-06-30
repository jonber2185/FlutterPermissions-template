import 'package:flutter/material.dart';

class AlertCardWidget extends StatelessWidget {
  final int time;
  final Function() removeAlarm;

  const AlertCardWidget({
    super.key,
    required this.time,
    required this.removeAlarm,
  });

  @override
  Widget build(BuildContext context) {
    int hour = time ~/ 100;
    if (hour > 12) hour -= 12;
    String minute = (time % 100).toString().padLeft(2, '0');
    String timeText =
        "${hour >= 12 ? "PM" : "AM"} ${hour.toString().padLeft(2, '0')}:$minute";

    return Container(
      width: double.infinity,
      height: 100,
      padding: EdgeInsets.symmetric(horizontal: 30),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 1),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(timeText),
          IconButton(
            onPressed: () => removeAlarm(),
            icon: Icon(Icons.delete_forever_rounded, size: 30),
          ),
        ],
      ),
    );
  }
}
