import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:mobile_frontend/src/features/home/domain/entities/employee.dart';

class EmployeeDialog extends StatelessWidget {
  const EmployeeDialog({super.key, required this.e});
  final Employee e;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (e.isActive) ...[SizedBox(width: 30)],
          Spacer(),
          Text(e.name),
          Spacer(),

          if (e.isActive) ...[
            Lottie.asset(
              'assets/lottie/active_status.json',
              width: 30,
              height: 30,
              repeat: true,
            ),
          ],
        ],
      ),

      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("Email: ${e.email}"),
          Text("Designation: ${e.designation}"),
          Text("Since: ${e.joinDate.year}"),
          Text("Years of Service: ${e.yearsOfService}"),
        ],
      ),
    );
  }
}
