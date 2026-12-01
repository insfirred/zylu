import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repos/employee_repo.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final EmployeeRepo employeeRepo;

  HomeBloc({required this.employeeRepo}) : super(HomeInit()) {
    on((event, emit) async {
      try {
        emit(HomeLoading());
        final employees = await employeeRepo.getEmployees();
        emit(HomeLoaded(employees: employees));
      } catch (e) {
        emit(HomeError(errorMsg: e.toString()));
      }
    });
  }
}
