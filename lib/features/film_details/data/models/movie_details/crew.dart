import 'package:equatable/equatable.dart';

class Crew extends Equatable {
  final int id;
  final String name;
  final String job;
  final String department;

  const Crew({
    required this.id,
    required this.name,
    required this.job,
    required this.department,
  });

  factory Crew.fromJson(Map<String, dynamic> json) {
    return Crew(
      id: json['id'],
      name: json['name'] ?? '',
      job: json['job'] ?? '',
      department: json['department'] ?? '',
    );
  }

  @override
  List<Object?> get props => [id, name, job, department];
}
