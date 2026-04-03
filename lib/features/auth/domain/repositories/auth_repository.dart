import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {
  /// Logs in user with email and password.
  /// Returns [UserEntity] on success, [Failure] on error.
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  });

  /// Logs out the current user and clears session.
  Future<Either<Failure, void>> logout();

  /// Returns the cached user if session is still valid.
  Future<Either<Failure, UserEntity?>> getCachedUser();
}
