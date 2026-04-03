import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.name,
    required super.email,
    required super.role,
    required super.department,
    super.avatarUrl,
    required super.token,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id']?.toString() ?? '',
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      role: json['role'] as String? ?? 'Employee',
      department: json['department'] as String? ?? 'General',
      avatarUrl: json['avatar_url'] as String?,
      token: json['token'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'role': role,
        'department': department,
        'avatar_url': avatarUrl,
        'token': token,
      };

  /// Mock user for demo / testing purposes.
  factory UserModel.mock() {
    return const UserModel(
      id: 'emp_001',
      name: 'Pradeep N',
      email: 'pradeep@vedaprinter.com',
      role: 'Senior Developer',
      department: 'Engineering',
      avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=pradeep',
      token: 'mock_token_abc123',
    );
  }
}
