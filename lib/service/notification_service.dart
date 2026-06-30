import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:notification/main.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;

class NotificationService {
  NotificationService._();

  // field
  static FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static NotificationDetails notificationDetails = NotificationDetails(
    android: AndroidNotificationDetails(
      "channelId",
      "channelName",
      priority: Priority.high,
      importance: Importance.max,
    ),
    iOS: DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    ),
  );

  // init
  static init() async {
    AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('app_icon');
    DarwinInitializationSettings iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    InitializationSettings initializationSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );
    tz.initializeTimeZones();
    final TimezoneInfo timezoneInfo = await FlutterTimezone.getLocalTimezone();
    final String timezoneName = timezoneInfo.identifier;
    tz.setLocalLocation(tz.getLocation(timezoneName));

    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (details) async {
        if (details.payload == "notification") {
          navigatorKey.currentState?.pushNamed('/notification');
        }
      },
    );
  }

  static Future<String> getInitialRoute() async {
    final NotificationAppLaunchDetails? details =
        await flutterLocalNotificationsPlugin.getNotificationAppLaunchDetails();

    String? initialRoute = '/';
    if (details?.didNotificationLaunchApp ?? false) {
      if (details?.notificationResponse?.payload == 'notification') {
        initialRoute = '/notification';
      }
    }
    return initialRoute;
  }

  // method
  static Future<List<int>> getAlarms() async {
    List<int> result = [];
    final pendings = await flutterLocalNotificationsPlugin
        .pendingNotificationRequests();

    for (var pending in pendings) {
      result.add(pending.id);
    }

    return result;
  }

  static Future<void> addAlarm({
    required int id,
    required String title,
    required String msg,
    required DateTime time,
    bool repeat = false,
    String? payload,
  }) async {
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    var scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );
    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(Duration(days: 1));
    }

    await flutterLocalNotificationsPlugin.zonedSchedule(
      id,
      title,
      msg,
      scheduledDate,
      notificationDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: repeat ? DateTimeComponents.time : null,
      payload: payload,
    );
    print("알림 설정 : $time");
  }

  static Future<void> cancelAlarms([List<int> ids = const []]) async {
    if (ids.isEmpty) {
      await flutterLocalNotificationsPlugin.cancelAll();
    } else {
      Future.forEach(ids, (id) async {
        await flutterLocalNotificationsPlugin.cancel(id);
        print("알림 삭제 : $id");
      });
    }
  }
}
