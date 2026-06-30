import 'package:device_calendar/device_calendar.dart';

class CalendarService {
  static final DeviceCalendarPlugin deviceCalendarPlugin =
      DeviceCalendarPlugin();

  static Future<List<Event>> getCalendarEvents({
    required String name,
    required int day,
  }) async {
    final calendarResult = await deviceCalendarPlugin.retrieveCalendars();

    if (calendarResult.isSuccess && calendarResult.data != null) {
      final calendars = calendarResult.data ?? [];

      String? calendarId;
      for (var calendar in calendars) {
        if (calendar.name == name) {
          calendarId = calendar.id;
          break;
        }
      }

      final startDate = DateTime.now();
      final endDate = DateTime.now().add(Duration(days: day));
      final eventsResult = await deviceCalendarPlugin.retrieveEvents(
        calendarId,
        RetrieveEventsParams(startDate: startDate, endDate: endDate),
      );

      if (eventsResult.isSuccess && eventsResult.data != null) {
        final List<Event> events = eventsResult.data!;
        return events;
      } else {
        print("calendarId에 해당하는 event가 없습니다.");
        return [];
      }
    } else {
      print("calendr를 조회할 수 없습니다.");
      return [];
    }
  }
}
