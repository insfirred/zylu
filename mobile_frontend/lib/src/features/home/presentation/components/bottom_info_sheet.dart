import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class BottomInfoSheet extends StatelessWidget {
  const BottomInfoSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Lottie.asset(
                'assets/lottie/active_status.json',
                width: 30,
                height: 30,
                repeat: true,
              ),
              SizedBox(width: 10),
              Text('represents that employee is active'),
            ],
          ),
          SizedBox(height: 10),
          Text(
            'And a user highlighted in green color represents that he/she is active and completed more than 5 years with the organization',
          ),
          SizedBox(height: 30),
          GestureDetector(
            onTap: () {
              Navigator.of(context).pop();
            },
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 24),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text("Got it", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
