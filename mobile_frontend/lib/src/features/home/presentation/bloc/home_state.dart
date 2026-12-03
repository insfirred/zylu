import '../../domain/entities/employee.dart';

abstract class HomeState {
  final bool switchValue;
  const HomeState({this.switchValue = false});
}

class HomeInit extends HomeState {
  const HomeInit({super.switchValue});
}

class HomeError extends HomeState {
  final String errorMsg;
  const HomeError({required this.errorMsg, super.switchValue});
}

class HomeLoaded extends HomeState {
  final List<Employee> employees;
  final int offset;
  const HomeLoaded({required this.employees, required this.offset, super.switchValue});
}
