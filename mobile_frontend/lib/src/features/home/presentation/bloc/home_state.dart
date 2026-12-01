import '../../domain/entities/employee.dart';

abstract class HomeState {}

class HomeInit implements HomeState {}

class HomeError implements HomeState {
  final String errorMsg;
  const HomeError({required this.errorMsg});
}

class HomeLoaded implements HomeState {
  final List<Employee> employees;
  final int offset;
  const HomeLoaded({required this.employees, required this.offset});
}
