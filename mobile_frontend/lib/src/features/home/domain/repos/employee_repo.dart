import '../entities/employee.dart';

abstract class EmployeeRepo {
  Future<List<Employee>> getEmployees({int? offset, int? limit, int? maxYears});
}
