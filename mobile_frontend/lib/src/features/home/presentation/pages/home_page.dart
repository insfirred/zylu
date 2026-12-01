import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../domain/entities/employee.dart';
import '../bloc/home_bloc.dart';
import '../components/bottom_info_sheet.dart';
import '../components/employee_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const _pageSize = 10;

  late final PagingController<int, Employee> _pagingController;

  @override
  void initState() {
    super.initState();
    _pagingController = PagingController<int, Employee>(
      fetchPage: (offset) async {
        final employees = await context.read<HomeBloc>().employeeRepo.getEmployees(
              offset: offset,
              limit: _pageSize,
            );
        return employees;
      },
      getNextPageKey: (state) {
        final items = state.items;
        if (items == null) return 0;
        // If the last page had fewer items than _pageSize, we're done
        final lastPage = state.pages?.last;
        if (lastPage != null && lastPage.length < _pageSize) return null;
        return items.length;
      },
    );
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Employees"),
        actions: [
          IconButton(
            onPressed: () => _openInfoSheet(context),
            icon: Icon(Icons.info),
          ),
        ],
      ),
      body: SafeArea(
        child: PagingListener(
          controller: _pagingController,
          builder: (context, state, fetchNextPage) =>
              PagedListView<int, Employee>(
            state: state,
            fetchNextPage: fetchNextPage,
            builderDelegate: PagedChildBuilderDelegate<Employee>(
              itemBuilder: (context, employee, index) =>
                  EmployeeTile(employee: employee),
              firstPageProgressIndicatorBuilder: (_) =>
                  Center(child: CircularProgressIndicator()),
              noItemsFoundIndicatorBuilder: (_) =>
                  Center(child: Text("No employees found")),
            ),
          ),
        ),
      ),
    );
  }

  void _openInfoSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => BottomInfoSheet(),
    );
  }
}
