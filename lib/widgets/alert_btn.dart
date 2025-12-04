import 'package:flutter/material.dart';

class CAlertBtn extends StatelessWidget {
  const CAlertBtn({
    super.key,
    required this.btnTxt,
    required this.onPressed,
  });

  final String btnTxt;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 30.0,
        right: 30.0,
        top: 20.0,
        bottom: 10.0,
      ),
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: 50.0,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).primaryColor,
            shadowColor: Theme.of(context).shadowColor,
          ),
          child: Text(
            btnTxt,
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
