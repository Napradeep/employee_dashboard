import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/data/datasources/auth_remote_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/presentation/providers/auth_provider.dart';
import 'features/dashboard/data/datasources/dashboard_remote_datasource.dart';
import 'features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'features/dashboard/domain/usecases/get_dashboard_data_usecase.dart';
import 'features/dashboard/presentation/providers/dashboard_provider.dart';
import 'router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to portrait mode (remove if landscape needed)
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // System UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const EmployeeDashboardApp());
}

class EmployeeDashboardApp extends StatelessWidget {
  const EmployeeDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ── Dependency Injection via MultiProvider ────────────────────────────
    return MultiProvider(
      providers: [
        // ── Auth Feature ──────────────────────────────────────────────────
        ChangeNotifierProvider<AuthProvider>(
          create: (_) {
            final dataSource = AuthRemoteDataSourceImpl();
            final repository = AuthRepositoryImpl(dataSource);
            return AuthProvider(
              loginUseCase: LoginUseCase(repository),
              logoutUseCase: LogoutUseCase(repository),
              getCachedUserUseCase: GetCachedUserUseCase(repository),
            )..checkSession(); // Auto-check session on start
          },
        ),

        // ── Dashboard Feature ─────────────────────────────────────────────
        ChangeNotifierProvider<DashboardProvider>(
          create: (_) {
            final dataSource = DashboardRemoteDataSourceImpl();
            final repository = DashboardRepositoryImpl(dataSource);
            return DashboardProvider(
              getStatsUseCase: GetDashboardStatsUseCase(repository),
              getLeavesUseCase: GetLeavesUseCase(repository),
              getHolidaysUseCase: GetHolidaysUseCase(repository),
              getAttendanceUseCase: GetAttendanceDetailsUseCase(repository),
            );
          },
        ),
      ],
      child: const _AppRoot(),
    );
  }
}

class _AppRoot extends StatelessWidget {
  const _AppRoot();

  @override
  Widget build(BuildContext context) {
    // Router must be created here so it has access to AuthProvider
    final authProvider = context.watch<AuthProvider>();
    final router = AppRouter.createRouter(authProvider);

    return MaterialApp.router(
      title: 'Employee Dashboard',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      routerConfig: router,
    );
  }
}
