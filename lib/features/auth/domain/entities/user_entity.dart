import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final String role;
  final String department;
  final String? avatarUrl;
  final String token;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.department,
    this.avatarUrl,
    required this.token,
  });

  @override
  List<Object?> get props => [id, name, email, role, department, avatarUrl, token];
}
