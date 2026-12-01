import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'src/core/api_service.dart';
import 'src/features/home/data/employee_repo_impl.dart';
import 'src/features/home/domain/repos/employee_repo.dart';
import 'src/features/home/presentation/bloc/home_bloc.dart';
import 'src/features/home/presentation/bloc/home_event.dart';
import 'src/features/home/presentation/pages/home_page.dart';

void main() {
  final ApiService apiService = ApiService();
  final EmployeeRepo employeeRepo = EmployeeRepoImpl(apiService: apiService);
  runApp(MyApp(employeeRepo: employeeRepo));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.employeeRepo});

  final EmployeeRepo employeeRepo;

  @override
  Widget build(BuildContext context) {
    // Wrapping MaterialApp with BlocProvider
    return BlocProvider(
      create: (context) {
        // Adding FetchEmployees() event to fetch employees
        return HomeBloc(employeeRepo: employeeRepo)..add(FetchEmployees());
      },
      child: MaterialApp(
        title: 'Employees',
        theme: ThemeData(),
        home: const HomePage(),
      ),
    );
  }
}
