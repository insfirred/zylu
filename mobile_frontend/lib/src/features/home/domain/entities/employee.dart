class Employee {
  final int id;
  final String name;
  final String email;
  final String designation;
  final DateTime joinDate;
  final bool isActive;
  final int yearsOfService;
  final bool isHighlighted;

  const Employee({
    required this.id,
    required this.name,
    required this.email,
    required this.designation,
    required this.joinDate,
    required this.isActive,
    required this.yearsOfService,
    required this.isHighlighted,
  });

  factory Employee.fromJson(Map<String, dynamic> json) => Employee(
    id: json['id'],
    name: json['name'],
    email: json['email'],
    designation: json['designation'],
    joinDate: json['join_date'],
    isActive: json['is_active'],
    yearsOfService: json['years_of_service'],
    isHighlighted: json['is_highlighted'],
  );
}
