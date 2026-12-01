import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/home_bloc.dart';
import '../bloc/home_state.dart';
import '../components/bottom_info_sheet.dart';
import '../components/employee_tile.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Employees"),
        actions: [
          IconButton(
            onPressed: () {
              _openInfoSheet(context);
            },
            icon: Icon(Icons.info),
          ),
        ],
      ),
      body: SafeArea(
        child: BlocConsumer<HomeBloc, HomeState>(
          listener: (context, state) {},
          builder: (context, state) {
            // Loading State while api is fetching data from server
            if (state is HomeLoading) {
              return Center(child: CircularProgressIndicator());
            }

            // Error State when api throws some error
            if (state is HomeError) {
              return Center(child: Text(state.errorMsg));
            }

            // State when the employees data is loaded
            if (state is HomeLoaded) {
              final employees = state.employees;

              // If there is no data on server
              if (employees.isEmpty) {
                return Center(child: Text("No employees found"));
              }

              return ListView.builder(
                itemCount: 10,
                itemBuilder:
                    (context, index) =>
                        EmployeeTile(employee: employees[index]),
              );
            }

            // Initial State
            return Center(child: Text("HOME"));
          },
        ),
      ),
    );
  }

  _openInfoSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => BottomInfoSheet(),
    );
  }
}
