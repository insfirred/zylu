import '../../../core/api_service.dart';
import '../domain/entities/employee.dart';
import '../domain/repos/employee_repo.dart';

class EmployeeRepoImpl implements EmployeeRepo {
  const EmployeeRepoImpl({required this.apiService});

  final ApiService apiService;

  @override
  Future<List<Employee>> getEmployees({int? offset, int? limit, int? maxYears}) async {
    try {
      Map<String, dynamic> queryMap = {};

      if (offset != null) queryMap['offset'] = offset;
      if (limit != null) queryMap['limit'] = limit;
      if (maxYears != null) queryMap['max_years'] = maxYears;

      final jsonResponse = await apiService.get<Map<String, dynamic>>(
        "/employees",
        query: queryMap,
      );
      final employeesJsonList = jsonResponse['data'] as List;
      return employeesJsonList.map((e) => Employee.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }
}
