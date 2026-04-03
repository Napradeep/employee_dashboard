import '../../../../core/errors/failures.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login({required String email, required String password});
}

/// Mock implementation — replace with real Dio calls for production.
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  // final DioClient _client;
  // AuthRemoteDataSourceImpl(this._client);

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 1500));

    // Mock credential check — replace with real API call
    if (email.trim().toLowerCase() == 'admin@veda.com' && password == 'admin123') {
      return UserModel.mock();
    }

    // Accept any valid email + password >= 6 chars as successful login
    if (password.length >= 6) {
      return UserModel(
        id: 'emp_${DateTime.now().millisecondsSinceEpoch}',
        name: _extractName(email),
        email: email,
        role: 'Employee',
        department: 'General',
        avatarUrl:
            'https://api.dicebear.com/7.x/avataaars/svg?seed=${email.hashCode}',
        token: 'token_${DateTime.now().millisecondsSinceEpoch}',
      );
    }

    throw const AuthFailure(
      message: 'Invalid credentials. Please try again.',
      statusCode: 401,
    );
  }

  String _extractName(String email) {
    final localPart = email.split('@').first;
    return localPart
        .replaceAll(RegExp(r'[._\-]'), ' ')
        .split(' ')
        .map((w) => w.isEmpty ? '' : '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');
  }
}
