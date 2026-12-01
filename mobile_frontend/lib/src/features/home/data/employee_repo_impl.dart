import '../../../core/api_service.dart';
import '../domain/entities/employee.dart';
import '../domain/repos/employee_repo.dart';

class EmployeeRepoImpl implements EmployeeRepo {
  const EmployeeRepoImpl({required this.apiService});

  final ApiService apiService;

  @override
  Future<List<Employee>> getEmployees() async {
    try {
      final jsonResponse = await apiService.get<Map<String, dynamic>>(
        "/employees",
      );
      final employeesJsonList = jsonResponse['data'] as List;
      return employeesJsonList.map((e) => Employee.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }
}
