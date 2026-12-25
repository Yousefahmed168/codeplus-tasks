import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../../../../core/widgets/main_button.dart';
import '../../../../core/widgets/password_text_form_field.dart';
import '../../../../i18n/strings.g.dart';
import '../../../auth/presentation/widgets/forgot_password_button.dart';
import 'admin_login_header.dart';

/// Credentials form of the admin login screen.
class AdminLoginForm extends StatelessWidget {
  const AdminLoginForm({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.rememberMe,
    required this.isLoading,
    required this.onRememberChanged,
    required this.onSubmit,
    required this.onForgotPassword,
    required this.onBack,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool rememberMe;
  final bool isLoading;
  final ValueChanged<bool> onRememberChanged;
  final VoidCallback onSubmit;
  final VoidCallback onForgotPassword;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: ListView(
        children: [
          AdminLoginHeader(onBack: onBack),

          // Email
          Text(t.common.email, style: context.semiBold14.textPrimary),
          8.verticalSpace,
          CustomTextFormField(
            controller: emailController,
            hintText: t.common.email,
            keyboardType: TextInputType.emailAddress,
            prefixIcon: Icon(
              MyIcons.emailOutlined,
              color: AppColors.textHint,
              size: 20.r,
            ),
            validator: (v) {
              if (v == null || v.isEmpty) {
                return t.common.validation.enterEmail;
              }
              if (!v.contains('@')) {
                return t.common.validation.validEmail;
              }
              return null;
            },
          ),

          8.verticalSpace,
          PasswordTextFormField(
            labelText: t.common.password,
            controller: passwordController,
            hintText: t.common.password,
            validator: (v) {
              if (v == null || v.isEmpty) {
                return t.common.validation.enterPassword;
              }
              if (v.length < 6) {
                return t.common.validation.minPassword;
              }
              return null;
            },
          ),
          8.verticalSpace,

          // Remember me + Forgot password
          Row(
            children: [
              Checkbox(
                value: rememberMe,
                onChanged: (v) => onRememberChanged(v ?? false),
                activeColor: AppColors.primary,
              ),
              Text(
                t.admin.login.rememberMe,
                style: context.regular14.textSecondary,
              ),
              const Spacer(),
              ForgotPasswordButton(onPressed: onForgotPassword),
            ],
          ),
          24.verticalSpace,

          // Login button
          MainButton(
            text: isLoading ? t.common.loading : t.admin.login.loginBtn,
            onPressed: isLoading ? null : onSubmit,
          ),
          24.verticalSpace,

          // Secure access note
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                MyIcons.shieldRounded,
                color: AppColors.primary,
                size: 16.r,
              ),
              8.horizontalSpace,
              Text(
                t.admin.login.secureAccess,
                style: context.regular12.textSecondary,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
