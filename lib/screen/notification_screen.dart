import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notification/service/notification_service.dart';
import 'package:notification/service/permission_service.dart';
import 'package:notification/widget/alert_card_widget.dart';
import 'package:permission_handler/permission_handler.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  int tab = 0;
  List<int> alarms = [];

  void _getAlarms() async {
    alarms = await NotificationService.getAlarms();
    setState(() {});
  }

  void _initState() async {
    await NotificationService.init();
    await PermissionService.getPermission(context, Permission.notification);
    _getAlarms();
  }

  @override
  void initState() {
    super.initState();
    _initState();
    _getAlarms();
  }

  Future<void> _popUp(BuildContext context) async {
    DateTime pickedDate = DateTime.now();

    await showCupertinoModalPopup(
      context: context,
      builder: (context) => Container(
        height: 340,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CupertinoButton(
                  child: Text("취소", style: TextStyle(color: Colors.red)),
                  onPressed: () => Navigator.pop(context),
                ),
                CupertinoButton(
                  child: Text("완료"),
                  onPressed: () async {
                    String meridiem = pickedDate.hour >= 12 ? "오후" : "오전";
                    String title =
                        "$meridiem ${pickedDate.hour > 12 ? pickedDate.hour - 12 : pickedDate.hour}시 ${pickedDate.minute}분이 되었어요!";

                    await NotificationService.addAlarm(
                      id: int.parse("${pickedDate.hour}${pickedDate.minute}"),
                      title: title,
                      msg: "설정하신 시간에 알람이 울려요!",
                      time: pickedDate,
                      payload: "notification",
                    );
                    _getAlarms();
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
            Expanded(
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.time,
                initialDateTime: pickedDate,
                onDateTimeChanged: (DateTime newTime) => pickedDate = newTime,
              ),
            ),
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Notification")),
      body: ListView.builder(
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        itemCount: alarms.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return ElevatedButton(
              onPressed: () => _popUp(context),
              style: ElevatedButton.styleFrom(
                splashFactory: InkSparkle.splashFactory,
                backgroundColor: Colors.white,
                minimumSize: Size(double.infinity, 70),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(26),
                  side: BorderSide(color: Colors.black, width: 1),
                ),
                foregroundColor: Colors.black,
              ),
              child: Icon(Icons.add_circle_outline, size: 30, weight: 100),
            );
          }
          return Column(
            children: [
              SizedBox(height: 10),
              AlertCardWidget(
                time: alarms[index - 1],
                removeAlarm: () async {
                  await NotificationService.cancelAlarms([alarms[index - 1]]);
                  _getAlarms();
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
