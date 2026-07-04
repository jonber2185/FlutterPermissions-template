# Flutter Permissions

> A Flutter demo app showcasing how to request, handle, and use common device permissions — **notifications**, **calendar**, **location**, and **biometric authentication**.

[한국어](README.ko.md)

<img src="./images/home.png" width="240"/>

---

## Features

- **Home** — a grid menu for navigating to each permission demo
- **Notification**
  - Request notification permission
  - Schedule a local alarm at a chosen time
  - View and cancel scheduled alarms
- **Calendar**
  - Request full calendar access permission
  - Read upcoming events (next 7 days) from device calendars
- **Location**
  - Request location permission
  - Fetch and display the current latitude/longitude
- **Biometric Auth**
  - Authenticate using the device's biometric/Face ID/fingerprint sensor

## Screenshots

### Home

<img src="./images/home.png" width="240"/>

A grid menu for navigating to each permission demo.

### Notification

<img src="./images/permission_notification.png" width="240"/>

Notification permission request prompt.

<img src="./images/notification_alarms.png" width="240"/>

Scheduled alarms list — swipe to cancel.

### Calendar

<img src="./images/permission_calendar.png" width="240"/>

Calendar (full access) permission request prompt.

<img src="./images/calendar_events.png" width="240"/>

Upcoming events for the next 7 days.

### Location

<table>
  <tr>
    <td align="center"><img src="./images/permission_location.png" width="240"/><br/>Location permission request</td>
    <td align="center"><img src="./images/permission_location_always.png" width="240"/><br/>"Allow all the time" vs. "Allow only while using the app"</td>
  </tr>
</table>

<img src="./images/location_coords.png" width="240"/>

Current latitude/longitude.

### Biometric Auth

<img src="./images/permission_auth.png" width="240"/>

Biometric authentication permission request prompt.

<img src="./images/auth_success.png" width="240"/>

Authenticated state.

## Tech Stack

| Layer | Technology |
|---|---|
| Language | Dart |
| Framework | Flutter |
| Permissions | [permission_handler](https://pub.dev/packages/permission_handler) ^12.0.1 |
| Local Notifications | [flutter_local_notifications](https://pub.dev/packages/flutter_local_notifications) ^19.5.0, [flutter_timezone](https://pub.dev/packages/flutter_timezone) ^5.0.1, [timezone](https://pub.dev/packages/timezone) ^0.10.1 |
| Calendar | [device_calendar](https://pub.dev/packages/device_calendar) |
| Location | [location](https://pub.dev/packages/location) ^8.0.1 |
| Biometric Auth | [local_auth](https://pub.dev/packages/local_auth) ^3.0.0 |

## How to Run

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart SDK `^3.9.2`)
- A connected device or emulator/simulator (Android, iOS, or desktop)

### Steps

```bash
flutter pub get
flutter run
```

## Usage

### Home Screen

A 2-column grid of cards, each navigating to a permission demo: **notification**, **calendar**, **location**, **bio auth**.

### Notification

| Action | Description |
|---|---|
| Open tab | Requests notification permission if not already granted |
| Add (+) | Pick a time with a Cupertino time picker, then schedule a local alarm |
| Swipe/remove | Cancel a scheduled alarm |

### Calendar

Requests full calendar access, then reads and lists events from the next 7 days across the device's calendars, sorted by start time.

### Location

Requests location permission, then displays the device's current latitude and longitude.

### Biometric Auth

Tap the lock icon to trigger device biometric authentication (Face ID / fingerprint). The icon and label update to reflect the authentication state.

## Note

- This project is intended for **learning and demonstration purposes** around Flutter permission handling.
- Platform-specific permission descriptions (e.g. `NSLocationWhenInUseUsageDescription`, Android `<uses-permission>`) must be configured in `ios/Runner/Info.plist` and `android/app/src/main/AndroidManifest.xml` for each permission to work correctly.
