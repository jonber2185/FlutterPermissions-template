# Flutter Permissions

> **알림**, **캘린더**, **위치**, **생체 인증** 등 디바이스의 주요 권한을 요청하고 처리하는 방법을 보여주는 Flutter 데모 앱입니다.

[English](README.md)

<img src="./images/home.png" width="240"/>

---

## 주요 기능

- **Home** — 각 권한 데모로 이동할 수 있는 그리드 메뉴
- **Notification (알림)**
  - 알림 권한 요청
  - 원하는 시간에 로컬 알람 예약
  - 예약된 알람 조회 및 취소
- **Calendar (캘린더)**
  - 캘린더 전체 접근 권한 요청
  - 디바이스 캘린더에서 향후 7일간의 일정 조회
- **Location (위치)**
  - 위치 권한 요청
  - 현재 위도/경도 조회 및 표시
- **Biometric Auth (생체 인증)**
  - 디바이스의 생체 인식(페이스 ID/지문) 센서를 이용한 인증

## 스크린샷

### Home

<img src="./images/home.png" width="240"/>

각 권한 데모로 이동할 수 있는 그리드 메뉴입니다.

### Notification (알림)

<img src="./images/permission_notification.png" width="240"/>

알림 권한 요청 화면입니다.

<img src="./images/notification_alarms.png" width="240"/>

예약된 알람 목록 — 스와이프하여 취소할 수 있습니다.

### Calendar (캘린더)

<img src="./images/permission_calendar.png" width="240"/>

캘린더 전체 접근 권한 요청 화면입니다.

<img src="./images/calendar_events.png" width="240"/>

향후 7일간의 일정 목록입니다.

### Location (위치)

<table>
  <tr>
    <td align="center"><img src="./images/permission_location.png" width="240"/><br/>위치 권한 요청</td>
    <td align="center"><img src="./images/permission_location_always.png" width="240"/><br/>"항상 허용" vs. "앱 사용 중에만 허용"</td>
  </tr>
</table>

<img src="./images/location_coords.png" width="240"/>

현재 위도/경도를 표시합니다.

### Biometric Auth (생체 인증)

<img src="./images/permission_auth.png" width="240"/>

생체 인증 권한 요청 화면입니다.

<img src="./images/auth_success.png" width="240"/>

인증 성공 후 상태 화면입니다.

## 기술 스택

| 영역 | 기술 |
|---|---|
| 언어 | Dart |
| 프레임워크 | Flutter |
| 권한 처리 | [permission_handler](https://pub.dev/packages/permission_handler) ^12.0.1 |
| 로컬 알림 | [flutter_local_notifications](https://pub.dev/packages/flutter_local_notifications) ^19.5.0, [flutter_timezone](https://pub.dev/packages/flutter_timezone) ^5.0.1, [timezone](https://pub.dev/packages/timezone) ^0.10.1 |
| 캘린더 | [device_calendar](https://pub.dev/packages/device_calendar) |
| 위치 | [location](https://pub.dev/packages/location) ^8.0.1 |
| 생체 인증 | [local_auth](https://pub.dev/packages/local_auth) ^3.0.0 |

## 실행 방법

### 사전 준비

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart SDK `^3.9.2`)
- 연결된 디바이스 또는 에뮬레이터/시뮬레이터 (Android, iOS, 데스크톱)

### 실행

```bash
flutter pub get
flutter run
```

## 사용 방법

### Home 화면

각 권한 데모로 이동하는 2열 그리드 카드입니다: **notification**, **calendar**, **location**, **bio auth**.

### Notification (알림)

| 동작 | 설명 |
|---|---|
| 탭 진입 | 권한이 없으면 알림 권한을 요청 |
| 추가(+) 버튼 | Cupertino 시간 선택기로 시간을 고른 뒤 로컬 알람 예약 |
| 삭제 | 예약된 알람 취소 |

### Calendar (캘린더)

캘린더 전체 접근 권한을 요청한 뒤, 디바이스 캘린더에서 향후 7일간의 일정을 조회하여 시작 시간 기준으로 정렬해 표시합니다.

### Location (위치)

위치 권한을 요청한 뒤, 디바이스의 현재 위도와 경도를 표시합니다.

### Biometric Auth (생체 인증)

자물쇠 아이콘을 눌러 디바이스 생체 인증(페이스 ID/지문)을 시도합니다. 인증 상태에 따라 아이콘과 텍스트가 갱신됩니다.

## 참고

- 이 프로젝트는 Flutter의 권한 처리 방식을 학습하고 보여주기 위한 용도입니다.
- 각 권한이 정상 동작하려면 `ios/Runner/Info.plist`(예: `NSLocationWhenInUseUsageDescription`)와 `android/app/src/main/AndroidManifest.xml`의 `<uses-permission>` 등 플랫폼별 권한 설명을 설정해야 합니다.
