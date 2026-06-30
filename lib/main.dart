import 'package:flutter/material.dart';
import 'package:notification/screen/home_screen.dart';
import 'package:notification/screen/notification_screen.dart';
import 'package:notification/service/notification_service.dart';
import 'package:notification/style.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init();
  String? initialRoute = await NotificationService.getInitialRoute();

  runApp(App(initialRoute: initialRoute));
}

class App extends StatelessWidget {
  final String? initialRoute;

  const App({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Permission",
      theme: Style.themeData,
      home: HomeScreen(),
      navigatorKey: navigatorKey,
      initialRoute: initialRoute,
      routes: {'/notification': (_) => NotificationScreen()},
    );
  }
}
