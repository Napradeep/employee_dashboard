import 'package:flutter/material.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/login_usecase.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthProvider extends ChangeNotifier {
  final LoginUseCase _loginUseCase;
  final LogoutUseCase _logoutUseCase;
  final GetCachedUserUseCase _getCachedUserUseCase;

  AuthStatus _status = AuthStatus.initial;
  UserEntity? _user;
  String? _errorMessage;

  AuthProvider({
    required LoginUseCase loginUseCase,
    required LogoutUseCase logoutUseCase,
    required GetCachedUserUseCase getCachedUserUseCase,
  })  : _loginUseCase = loginUseCase,
        _logoutUseCase = logoutUseCase,
        _getCachedUserUseCase = getCachedUserUseCase;

  // ── Getters ────────────────────────────────────────────────────────────────
  AuthStatus get status => _status;
  UserEntity? get user => _user;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _status == AuthStatus.loading;
  bool get isAuthenticated => _status == AuthStatus.authenticated;

  // ── Methods ────────────────────────────────────────────────────────────────

  /// Check if a session exists on app start
  Future<void> checkSession() async {
    _setStatus(AuthStatus.loading);
    final result = await _getCachedUserUseCase();
    result.fold(
      (failure) => _setStatus(AuthStatus.unauthenticated),
      (user) {
        if (user != null) {
          _user = user;
          _setStatus(AuthStatus.authenticated);
        } else {
          _setStatus(AuthStatus.unauthenticated);
        }
      },
    );
  }

  /// Login with email and password
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    _setStatus(AuthStatus.loading);
    _errorMessage = null;

    final result = await _loginUseCase(email: email, password: password);

    return result.fold(
      (failure) {
        _errorMessage = failure.message;
        _setStatus(AuthStatus.unauthenticated);
        return false;
      },
      (user) {
        _user = user;
        _setStatus(AuthStatus.authenticated);
        return true;
      },
    );
  }

  /// Logout and clear session
  Future<void> logout() async {
    _setStatus(AuthStatus.loading);
    await _logoutUseCase();
    _user = null;
    _errorMessage = null;
    _setStatus(AuthStatus.unauthenticated);
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void _setStatus(AuthStatus status) {
    _status = status;
    notifyListeners();
  }
}
