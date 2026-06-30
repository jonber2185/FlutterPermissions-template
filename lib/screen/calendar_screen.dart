import 'package:device_calendar/device_calendar.dart';
import 'package:flutter/material.dart';
import 'package:notification/service/calendar_service.dart';
import 'package:notification/service/permission_service.dart';
import 'package:notification/widget/event_card_widget.dart';
import 'package:permission_handler/permission_handler.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  List<Event> events = [];

  void _initState() async {
    await PermissionService.getPermission(
      context,
      Permission.calendarFullAccess,
    );

    events = [
      ...await CalendarService.getCalendarEvents(name: "일", day: 7),
      ...await CalendarService.getCalendarEvents(name: "나", day: 7),
    ];
    events.sort((a, b) => a.start!.compareTo(b.start!));
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calender")),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30),
        child: ListView.builder(
          itemCount: events.length,
          itemBuilder: (context, i) => Column(
            children: [
              SizedBox(height: 10),
              EventCardWidget(event: events[i]),
            ],
          ),
        ),
      ),
    );
  }
}
