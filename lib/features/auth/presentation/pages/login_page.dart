import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/validators.dart';
import '../providers/auth_provider.dart';
import '../widgets/custom_text_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  Future<void> _onLogin() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    final authProvider = context.read<AuthProvider>();
    final success = await authProvider.login(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );

    if (!mounted) return;
    if (success) {
      context.go('/dashboard');
    } else {
      _showError(authProvider.errorMessage ?? AppStrings.genericError);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(AppDimensions.md),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // ── Background decoration ────────────────────────────────────────
          _BackgroundDecoration(size: size),

          // ── Main content ─────────────────────────────────────────────────
          SafeArea(
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.screenPaddingH,
              ),
              child: Column(
                children: [
                  SizedBox(height: size.height * 0.08),

                  // Logo & title
                  _LogoSection(),

                  SizedBox(height: size.height * 0.06),

                  // Form card
                  _FormCard(
                    formKey: _formKey,
                    emailController: _emailController,
                    passwordController: _passwordController,
                    emailFocus: _emailFocus,
                    passwordFocus: _passwordFocus,
                    onLogin: _onLogin,
                  ),

                  const SizedBox(height: AppDimensions.lg),

                  // Demo credentials hint
                  _DemoHint(
                    onTap: () {
                      _emailController.text = 'admin@veda.com';
                      _passwordController.text = 'Admin@123X';
                    },
                  ),

                  const SizedBox(height: AppDimensions.xl),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Background Decoration ────────────────────────────────────────────────────
class _BackgroundDecoration extends StatelessWidget {
  final Size size;
  const _BackgroundDecoration({required this.size});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -size.height * 0.15,
          right: -size.width * 0.2,
          child: Container(
            width: size.width * 0.7,
            height: size.width * 0.7,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.primary.withValues(alpha: 0.25),
                  AppColors.primary.withValues(alpha: 0),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: -size.height * 0.1,
          left: -size.width * 0.2,
          child: Container(
            width: size.width * 0.6,
            height: size.width * 0.6,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.accent.withValues(alpha: 0.18),
                  AppColors.accent.withValues(alpha: 0),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Logo Section ─────────────────────────────────────────────────────────────
class _LogoSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Animate(
          effects: const [
            FadeEffect(duration: Duration(milliseconds: 700)),
            ScaleEffect(
              begin: Offset(0.6, 0.6),
              end: Offset(1, 1),
              duration: Duration(milliseconds: 700),
              curve: Curves.elasticOut,
            ),
          ],
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.4),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: const Icon(
              Icons.dashboard_rounded,
              color: Colors.white,
              size: 40,
            ),
          ),
        ),
        const SizedBox(height: AppDimensions.lg),
        Animate(
          effects: const [
            FadeEffect(delay: Duration(milliseconds: 300), duration: Duration(milliseconds: 500)),
            SlideEffect(
              delay: Duration(milliseconds: 500),
              begin: Offset(0, 0.3),
              end: Offset.zero,
              duration: Duration(milliseconds: 600),
              curve: Curves.easeOutCubic,
            ),
            ShimmerEffect(
              delay: Duration(milliseconds: 1200),
              duration: Duration(milliseconds: 1500),
              color: Colors.white12,
            ),
          ],
          child: Column(
            children: [
              Text(
                AppStrings.welcomeBack,
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: AppDimensions.xs),
              Text(
                AppStrings.loginSubtitle,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Form Card ────────────────────────────────────────────────────────────────
class _FormCard extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final FocusNode emailFocus;
  final FocusNode passwordFocus;
  final VoidCallback onLogin;

  const _FormCard({
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.emailFocus,
    required this.passwordFocus,
    required this.onLogin,
  });

  @override
  Widget build(BuildContext context) {
    return Animate(
      effects: const [
        FadeEffect(delay: Duration(milliseconds: 500), duration: Duration(milliseconds: 600)),
        SlideEffect(
          delay: Duration(milliseconds: 500),
          begin: Offset(0, 0.3),
          end: Offset.zero,
          duration: Duration(milliseconds: 600),
          curve: Curves.easeOutCubic,
        ),
      ],
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.lg),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
          border: Border.all(color: AppColors.border, width: 0.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              // Email field
              CustomTextField(
                controller: emailController,
                focusNode: emailFocus,
                label: AppStrings.email,
                hint: AppStrings.emailHint,
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                validator: AppValidators.validateEmail,
                onEditingComplete: () {
                  emailFocus.unfocus();
                  FocusScope.of(context).requestFocus(passwordFocus);
                },
              ),
              const SizedBox(height: AppDimensions.md),

              // Password field
              CustomTextField(
                controller: passwordController,
                focusNode: passwordFocus,
                label: AppStrings.password,
                hint: AppStrings.passwordHint,
                prefixIcon: Icons.lock_outline_rounded,
                isPassword: true,
                textInputAction: TextInputAction.done,
                validator: (val) => AppValidators.validatePassword(val, email: emailController.text.trim()),
                onEditingComplete: onLogin,
              ),
              const SizedBox(height: AppDimensions.lg + AppDimensions.sm),

              // Login button
              Consumer<AuthProvider>(
                builder: (context, auth, _) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      gradient: auth.isLoading
                          ? null
                          : AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(AppDimensions.buttonRadius),
                      boxShadow: auth.isLoading
                          ? []
                          : [
                              BoxShadow(
                                color: AppColors.primary.withValues(alpha: 0.4),
                                blurRadius: 16,
                                offset: const Offset(0, 6),
                              ),
                            ],
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      height: AppDimensions.buttonHeight,
                      child: ElevatedButton(
                        onPressed: auth.isLoading ? null : onLogin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: auth.isLoading
                              ? AppColors.surfaceVariant
                              : Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppDimensions.buttonRadius),
                          ),
                        ),
                        child: auth.isLoading
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: AppColors.primary,
                                ),
                              )
                            : const Text(
                                AppStrings.loginButton,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.5,
                                  color: Colors.white,
                                ),
                              ).animate(onPlay: (controller) => controller.repeat(reverse: true)).shimmer(duration: const Duration(seconds: 3), color: Colors.white54),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Demo Hint ────────────────────────────────────────────────────────────────
class _DemoHint extends StatelessWidget {
  final VoidCallback onTap;
  const _DemoHint({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Animate(
      effects: const [
        FadeEffect(delay: Duration(milliseconds: 800), duration: Duration(milliseconds: 500)),
      ],
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.surfaceVariant,
            borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
            border: Border.all(color: AppColors.border, width: 0.5),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.info_outline, color: AppColors.accent, size: 16),
              const SizedBox(width: 8),
              Text(
                'Demo: admin@veda.com / Admin@123X  (tap)',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
