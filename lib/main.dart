import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:awesome_notifications_demo/screens/home_screen.dart'
    show CHomeScreen;
import 'package:awesome_notifications_demo/services/alert_services.dart'
    show CAlertServices;
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await CAlertServices.initializeNotifications();

  // AwesomeNotifications().initialize(
  //   // set the icon to null if you want to use the default app icon
  //   null,
  //   [
  //     NotificationChannel(
  //       channelGroupKey: 'basic_channel_group',
  //       channelKey: 'basic_channel',
  //       channelName: 'Basic notifications',
  //       channelDescription: 'Notification channel for basic tests',
  //       defaultColor: Colors.brown,
  //       enableLights: true,
  //       enableVibration: true,
  //       ledColor: Colors.brown,
  //     ),
  //   ],
  //   // Channel groups are only visual and are not required
  //   channelGroups: [
  //     NotificationChannelGroup(
  //       channelGroupKey: 'basic_channel_group',
  //       channelGroupName: 'Basic group',
  //     ),
  //   ],
  //   debug: true,
  // );
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  static GlobalKey<NavigatorState> navKey = GlobalKey<NavigatorState>();

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    const secondaryColor = Colors.brown;

    return MaterialApp(
      key: navKey,
      title: 'flutter awesome notifications demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        primarySwatch: Colors.deepOrange,
        shadowColor: secondaryColor,
      ),
      home: const CHomeScreen(),
    );
  }
}
