import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../domain/entities/employee.dart';
import 'employee_dialog.dart';

class EmployeeTile extends StatelessWidget {
  const EmployeeTile({super.key, required this.employee});

  final Employee employee;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        _showEmployeeDialog(context);
      },
      title: Text(
        employee.name,
        style: TextStyle(color: employee.isHighlighted ? Colors.green : null),
      ),

      subtitle: Text(
        employee.email,
        style: TextStyle(color: employee.isHighlighted ? Colors.green : null),
      ),
      tileColor:
          employee.isHighlighted ? Color.fromARGB(255, 192, 244, 192) : null,
      leading: CircleAvatar(child: Icon(Icons.person)),
      trailing:
          employee.isActive
              ? Lottie.asset(
                'assets/lottie/active_status.json',
                width: 24,
                height: 24,
                repeat: true,
              )
              : null,
    );
  }

  _showEmployeeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => EmployeeDialog(e: employee),
    );
  }
}
