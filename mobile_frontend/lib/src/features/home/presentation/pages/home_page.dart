import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../domain/entities/employee.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';
import '../components/bottom_info_sheet.dart';
import '../components/employee_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const _pageSize = 10;
  static const _filterMaxYears = 5;

  bool _filterEnabled = false;
  late PagingController<int, Employee> _pagingController;

  @override
  void initState() {
    super.initState();
    _pagingController = _buildPagingController();
  }

  PagingController<int, Employee> _buildPagingController() {
    return PagingController<int, Employee>(
      fetchPage: (offset) async {
        final employees = await context
            .read<HomeBloc>()
            .employeeRepo
            .getEmployees(
              offset: offset,
              limit: _pageSize,
              maxYears: _filterEnabled ? _filterMaxYears : null,
            );
        return employees;
      },
      getNextPageKey: (state) {
        final items = state.items;
        if (items == null) return 0;
        final lastPage = state.pages?.last;
        if (lastPage != null && lastPage.length < _pageSize) return null;
        return items.length;
      },
    );
  }

  void _onFilterToggled(bool value) {
    context.read<HomeBloc>().add(ToggleSwitch(value: value));
    _filterEnabled = value;
    _pagingController.dispose();
    _pagingController = _buildPagingController();
    setState(() {});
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
        leading: BlocSelector<HomeBloc, HomeState, bool>(
          selector: (state) => state.switchValue,
          builder: (context, switchValue) {
            return Switch(value: switchValue, onChanged: _onFilterToggled);
          },
        ),
      ),
      body: SafeArea(
        child: PagingListener(
          controller: _pagingController,
          builder:
              (context, state, fetchNextPage) => PagedListView<int, Employee>(
                state: state,
                fetchNextPage: fetchNextPage,
                builderDelegate: PagedChildBuilderDelegate<Employee>(
                  itemBuilder:
                      (context, employee, index) =>
                          EmployeeTile(employee: employee),
                  firstPageProgressIndicatorBuilder:
                      (_) => Center(child: CircularProgressIndicator()),
                  noItemsFoundIndicatorBuilder:
                      (_) => Center(child: Text("No employees found")),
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
