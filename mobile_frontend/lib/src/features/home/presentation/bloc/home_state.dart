import '../../domain/entities/employee.dart';

abstract class HomeState {}

class HomeInit implements HomeState {}

class HomeLoading implements HomeState {}

class HomeError implements HomeState {
  final String errorMsg;
  const HomeError({required this.errorMsg});
}

class HomeLoaded implements HomeState {
  final List<Employee> employees;
  const HomeLoaded({required this.employees});
}
