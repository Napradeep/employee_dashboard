import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/dialog_utils.dart';
import '../../../../core/widgets/app_states.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../providers/dashboard_provider.dart';
import '../widgets/dashboard_app_bar.dart';
import '../widgets/dashboard_body.dart';
import '../widgets/shimmer_loading.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DashboardProvider>().loadDashboard();
    });
  }

  Future<void> _onRefresh() async {
    await context.read<DashboardProvider>().refresh();
  }

  Future<void> _onLogout() async {
    final confirmed = await DialogUtils.showLogoutDialog(context);
    if (confirmed == true && mounted) {
      await context.read<AuthProvider>().logout();
      if (mounted) context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: DashboardAppBar(
        userName: user?.name ?? 'Employee',
        onLogout: _onLogout,
      ),
      body: Consumer<DashboardProvider>(
        builder: (context, dashboard, _) {
          if (dashboard.status == DashboardStatus.loading) {
            return const DashboardShimmer();
          }
          if (dashboard.status == DashboardStatus.error) {
            return AppErrorState(
              message: dashboard.errorMessage ?? AppStrings.genericError,
              onRetry: _onRefresh,
            );
          }
          return DashboardBody(
            dashboard: dashboard,
            user: user,
            onRefresh: _onRefresh,
          );
        },
      ),
    );
  }
}
