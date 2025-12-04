import 'package:awesome_notifications_demo/widgets/top_bar.dart' show CTopBar;
import 'package:flutter/material.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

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
        child: SizedBox(
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: const [
              CTopBar(
                title: 'screen 2',
              ),
              Spacer(),
              Center(
                child: Text(
                  'navigated from notifications',
                ),
              ),
              Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
