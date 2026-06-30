import 'package:device_calendar/device_calendar.dart';
import 'package:flutter/material.dart';

class EventCardWidget extends StatelessWidget {
  final Event event;

  EventCardWidget({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    String title = event.title.toString();
    String month = event.start!.month.toString().padLeft(2, "0");
    String day = event.start!.day.toString().padLeft(2, "0");
    String hour = event.start!.hour.toString().padLeft(2, "0");
    String minute = event.start!.minute.toString().padLeft(2, "0");

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 26, vertical: 20),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 1),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "$title",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
          ),
          Text(
            "${event.start!.year}.$month.$day $hour:$minute",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w300),
          ),
        ],
      ),
    );
  }
}
