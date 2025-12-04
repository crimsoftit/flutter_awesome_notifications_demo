import 'package:awesome_notifications/awesome_notifications.dart'
    show NotificationLayout, ActionType, NotificationActionButton;
import 'package:awesome_notifications_demo/services/alert_services.dart'
    show CAlertServices;
import 'package:awesome_notifications_demo/widgets/alert_btn.dart'
    show CAlertBtn;
import 'package:awesome_notifications_demo/widgets/top_bar.dart';
import 'package:flutter/material.dart';

class CHomeScreen extends StatelessWidget {
  const CHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(context).primaryColor,
              Colors.grey,
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const CTopBar(
              title: 'flutter awesome notifications demo',
            ),
            CAlertBtn(
              btnTxt: 'normal alert',
              onPressed: () async {
                await CAlertServices.displayAlert(
                  body: "alert body",
                  title: 'alert title',
                );
              },
            ),
            CAlertBtn(
              btnTxt: 'alert with summary',
              onPressed: () async {
                await CAlertServices.displayAlert(
                  body: "alert body",
                  title: 'alert title',
                  alertLayout: NotificationLayout.Inbox,
                  summary:
                      'this summary is useless... in fact, there\'s nothing here!',
                );
              },
            ),

            CAlertBtn(
              btnTxt: 'alert with progress bar',
              onPressed: () async {
                CAlertServices.displayAlert(
                  body: "alert body",
                  title: 'alert title',
                  alertLayout: NotificationLayout.ProgressBar,
                  summary:
                      'this summary is useless... in fact, there\'s nothing here!',
                );
              },
            ),

            CAlertBtn(
              btnTxt: 'msg alert',
              onPressed: () async {
                await CAlertServices.displayAlert(
                  body: "alert body",
                  title: 'alert title',
                  alertLayout: NotificationLayout.Messaging,
                  summary:
                      'this summary is useless... in fact, there\'s nothing here!',
                );
              },
            ),
            CAlertBtn(
              btnTxt: 'big image alert',
              onPressed: () async {
                await CAlertServices.displayAlert(
                  bigPicture:
                      "https://media.istockphoto.com/id/1593145612/photo/emergency-warning-alert-alarm-on-smartphone-data-network-protection-virus-alarm.jpg?s=612x612&w=0&k=20&c=2y4m-Fx90y7Qsrew7nL9IdJ9Vz7aT31xe0d3XRGdSIc=",
                  body: "alert body",
                  title: 'alert title',
                  alertLayout: NotificationLayout.BigPicture,
                  summary:
                      'big picture alert summary... in fact, there\'s nothing here!',
                );
              },
            ),
            CAlertBtn(
              btnTxt: 'alert with action buttons',
              onPressed: () async {
                await CAlertServices.displayAlert(
                  actionButtons: [
                    NotificationActionButton(
                      actionType: ActionType.SilentBackgroundAction,
                      key: 'REDIRECT',
                      label: 'redirect',
                    ),
                  ],

                  body: "alert body",
                  payload: {
                    "navigate": "true",
                  },
                  title: 'alert title',
                  alertLayout: NotificationLayout.BigPicture,
                  summary:
                      'big picture alert summary... in fact, there\'s nothing here!',
                );
              },
            ),

            CAlertBtn(
              btnTxt: 'scheduled alert',
              onPressed: () async {
                await CAlertServices.displayAlert(
                 

                  body: "alert was fired after 5 seconds",
                  payload: {
                    "navigate": "true",
                  },
                  scheduled: true,
                  interval: 5,
                  title: 'alert title',
                  alertLayout: NotificationLayout.BigPicture,
                  summary:
                      'big picture alert summary... in fact, there\'s nothing here!',
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
