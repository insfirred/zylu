import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repos/employee_repo.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final EmployeeRepo employeeRepo;

  HomeBloc({required this.employeeRepo}) : super(HomeInit()) {
    on<FetchEmployees>((event, emit) async {
      try {
        final employees = await employeeRepo.getEmployees(
          offset: event.offset,
          limit: event.limit,
        );
        emit(HomeLoaded(employees: employees, offset: event.offset ?? 0, switchValue: state.switchValue));
      } catch (e) {
        emit(HomeError(errorMsg: e.toString(), switchValue: state.switchValue));
      }
    });

    on<ToggleSwitch>((event, emit) {
      if (state is HomeLoaded) {
        final current = state as HomeLoaded;
        emit(HomeLoaded(employees: current.employees, offset: current.offset, switchValue: event.value));
      } else {
        emit(HomeInit(switchValue: event.value));
      }
    });
  }
}
