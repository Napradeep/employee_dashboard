import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/widgets/not_found_page.dart';
import '../features/auth/presentation/pages/login_page.dart';
import '../features/auth/presentation/providers/auth_provider.dart';
import '../features/dashboard/presentation/pages/dashboard_page.dart';

class AppRouter {
  static const String loginPath = '/login';
  static const String dashboardPath = '/dashboard';

  static GoRouter createRouter(AuthProvider authProvider) {
    final authRefreshNotifier = _AuthRefreshNotifier(authProvider);

    return GoRouter(
      initialLocation: loginPath,
      debugLogDiagnostics: false,
      refreshListenable: authRefreshNotifier,
      redirect: (BuildContext context, GoRouterState state) {
        final isAuthenticated = authProvider.isAuthenticated;
        final isLoggingIn = state.matchedLocation == loginPath;

        if (!isAuthenticated && !isLoggingIn) return loginPath;
        if (isAuthenticated && isLoggingIn) return dashboardPath;
        return null;
      },
      routes: [
        GoRoute(
          path: loginPath,
          name: 'login',
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const LoginPage(),
            transitionsBuilder: _fadeTransition,
          ),
        ),
        GoRoute(
          path: dashboardPath,
          name: 'dashboard',
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const DashboardPage(),
            transitionsBuilder: _slideTransition,
          ),
        ),
      ],
      errorBuilder: (context, state) => NotFoundPage(error: state.error),
    );
  }

  static Widget _fadeTransition(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return FadeTransition(opacity: animation, child: child);
  }

  static Widget _slideTransition(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(1.0, 0.0),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
      child: child,
    );
  }
}



class _AuthRefreshNotifier extends ChangeNotifier {
  final AuthProvider authProvider;
  late bool _isAuthenticated;

  _AuthRefreshNotifier(this.authProvider) {
    _isAuthenticated = authProvider.isAuthenticated;
    authProvider.addListener(_listener);
  }

  void _listener() {
    if (authProvider.isAuthenticated != _isAuthenticated) {
      _isAuthenticated = authProvider.isAuthenticated;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    authProvider.removeListener(_listener);
    super.dispose();
  }
}
