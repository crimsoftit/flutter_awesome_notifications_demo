import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:awesome_notifications_demo/main.dart';
import 'package:awesome_notifications_demo/screens/second_screen.dart';
import 'package:flutter/material.dart' show Colors, MaterialPageRoute;
import 'package:flutter/rendering.dart';

class CAlertServices {
  static Future<void> initializeNotifications() async {
    await AwesomeNotifications().initialize(
      null,
      [
        NotificationChannel(
          channelDescription: 'notification channel for basic tests',
          channelGroupKey: 'basic_channel_group',
          channelKey: 'basic_channel',
          channelName: 'basic notifications',
          channelShowBadge: true,
          //criticalAlerts: true,
          defaultColor: Colors.brown,
          enableLights: true,
          enableVibration: true,
          //mportance: NotificationImportance.Max,
          ledColor: Colors.white,
          onlyAlertOnce: true,
          playSound: true,
        ),
      ],
      channelGroups: [
        NotificationChannelGroup(
          channelGroupKey: 'high_importance_channel_group',
          channelGroupName: 'group 1',
        ),
      ],
      debug: true,
    );

    await AwesomeNotifications().isNotificationAllowed().then(
      (isAllowed) async {
        if (!isAllowed) {
          await AwesomeNotifications().requestPermissionToSendNotifications();
        }
      },
    );

    await AwesomeNotifications().setListeners(
      onActionReceivedMethod: onActionReceivedMethod,
      onNotificationCreatedMethod: onNotificationCreatedMethod,
      onNotificationDisplayedMethod: onNotificationDisplayedMethod,
      onDismissActionReceivedMethod: onDismissActionReceivedMethod,
    );
  }

  /// -- method detects when a new notification or schedule is created --
  static Future<void> onNotificationCreatedMethod(
    ReceivedNotification receivedNotification,
  ) async {
    debugPrint('alert created!');
  }

  /// -- method detects when a new notification is displayed --
  static Future<void> onNotificationDisplayedMethod(
    ReceivedNotification displayedNotification,
  ) async {
    debugPrint('alert displayed!');
  }

  /// -- method detects if the user dismissed a notification --
  static Future<void> onDismissActionReceivedMethod(
    ReceivedAction receivedAction,
  ) async {
    debugPrint('alert dismissed');
  }

  /// -- method detects when the user taps on a notification or action button --
  static Future<void> onActionReceivedMethod(
    ReceivedAction receivedAction,
  ) async {
    debugPrint('alert receive action');

    final payload = receivedAction.payload ?? {};
    if (payload["navigate"] == "true") {
      MainApp.navKey.currentState?.push(
        MaterialPageRoute(
          builder: (_) {
            return const SecondScreen();
          },
        ),
      );
    }
  }

  /// -- display an alert --
  static Future<void> displayAlert({
    required final String body,
    title,
    final bool scheduled = false,
    final int? interval,
    final String? bigPicture,
    summary,
    final Map<String, String>? payload,
    final ActionType actionType = ActionType.Default,
    final NotificationLayout alertLayout = NotificationLayout.Default,
    final NotificationCategory? category,
    final List<NotificationActionButton>? actionButtons,
  }) async {
    assert(!scheduled || (scheduled && interval != null));

    await AwesomeNotifications().createNotification(
      actionButtons: actionButtons,
      content: NotificationContent(
        actionType: actionType,
        id: -1,
        body: body,
        bigPicture: bigPicture,
        category: category,
        channelKey: 'basic_channel',
        notificationLayout: alertLayout,
        payload: payload,
        summary: summary,
        title: title,
      ),
      schedule: scheduled
          ? NotificationInterval(
              interval: Duration(seconds: interval ?? 60),
              preciseAlarm: true,
              timeZone: await AwesomeNotifications()
                  .getLocalTimeZoneIdentifier(),
            )
          : null,
    );
  }
}
