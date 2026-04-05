import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../providers/auth_provider.dart';

class LoginFormCard extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final FocusNode emailFocus;
  final FocusNode passwordFocus;
  final VoidCallback onLogin;

  const LoginFormCard({
    super.key,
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
              Consumer<AuthProvider>(
                builder: (context, auth, _) {
                  return PrimaryGradientButton(
                    text: AppStrings.loginButton,
                    isLoading: auth.isLoading,
                    onPressed: onLogin,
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
