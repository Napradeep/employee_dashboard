import 'package:employe_dashboard/rootapp.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'features/auth/data/datasources/auth_remote_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/presentation/providers/auth_provider.dart';
import 'features/dashboard/data/datasources/dashboard_remote_datasource.dart';
import 'features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'features/dashboard/domain/usecases/get_dashboard_data_usecase.dart';
import 'features/dashboard/presentation/providers/dashboard_provider.dart';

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
  // runApp(
  //   DevicePreview(
  //     enabled: !kReleaseMode,
  //     builder: (context) => const EmployeeDashboardApp(),
  //   ),
  // );
}

class EmployeeDashboardApp extends StatelessWidget {
  const EmployeeDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthProvider>(
          create: (_) {
            final dataSource = AuthRemoteDataSourceImpl();
            final repository = AuthRepositoryImpl(dataSource);
            return AuthProvider(
              loginUseCase: LoginUseCase(repository),
              logoutUseCase: LogoutUseCase(repository),
              getCachedUserUseCase: GetCachedUserUseCase(repository),
            )..checkSession();
          },
        ),

        // ── Dashboard Feature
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
      child: const AppRoot(),
    );
  }
}
