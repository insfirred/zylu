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
    id: json['id'] as int,
    name: json['name'] as String,
    email: json['email'] as String,
    designation: json['designation'] as String,
    joinDate: DateTime.parse(json['join_date'] as String),
    isActive: json['is_active'] as bool,
    yearsOfService: json['years_of_service'] as int,
    isHighlighted: json['is_highlighted'] as bool,
  );
}
