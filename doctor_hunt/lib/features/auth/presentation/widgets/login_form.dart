import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/utils/app_images.dart';
import '../../../../core/widgets/custom_back_button.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../../../../core/widgets/main_button.dart';
import '../../../../core/widgets/password_text_form_field.dart';
import '../../../../i18n/strings.g.dart';
import 'forgot_password_dialog.dart';
import 'social_button.dart';

/// Scrollable login form: social sign-in, credentials and register link.
class LoginForm extends StatelessWidget {
  const LoginForm({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.isLoading,
    required this.onLogin,
    required this.onGoogleTap,
    required this.onForgotPassword,
    required this.onBack,
    required this.onRegister,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool isLoading;
  final VoidCallback onLogin;
  final VoidCallback onGoogleTap;
  final ValueChanged<String> onForgotPassword;
  final VoidCallback onBack;
  final VoidCallback onRegister;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: EdgeInsets.all(24.r),
        child: Form(
          key: formKey,
          child: ListView(
            children: [
              3.verticalSpace,
              // Back button
              Align(
                alignment: Alignment.centerLeft,
                child: CustomBackButton(onTap: onBack),
              ),
              10.verticalSpace,
              Text(
                t.auth.login.title,
                style: context.bold24.textPrimary,
                textAlign: TextAlign.center,
              ),
              12.verticalSpace,
              Text(
                t.auth.login.subtitle,
                style: context.regular14.textSecondary,
                textAlign: TextAlign.center,
              ),
              70.verticalSpace,
              Row(
                children: [
                  Expanded(
                    child: SocialButton(
                      label: t.common.google,
                      icon: SvgPicture.asset(
                        AppImages.google,
                        width: 20.r,
                        height: 20.r,
                      ),
                      onTap: isLoading ? () {} : onGoogleTap,
                    ),
                  ),
                ],
              ),
              28.verticalSpace,
              CustomTextFormField(
                textInputAction: TextInputAction.next,
                controller: emailController,
                hintText: t.common.email,
                keyboardType: TextInputType.emailAddress,
                suffixIcon: Icon(
                  MyIcons.checkCircleRounded,
                  color: AppColors.primary,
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
              16.verticalSpace,
              PasswordTextFormField(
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
              28.verticalSpace,
              MainButton(
                text: isLoading
                    ? t.auth.login.loggingIn
                    : t.auth.login.submitBtn,
                onPressed: isLoading ? null : onLogin,
              ),
              16.verticalSpace,
              ForgotPasswordButton(
                emailController: emailController,
                onSend: onForgotPassword,
              ),
              70.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    t.auth.login.noAccount,
                    style: context.regular14.textSecondary,
                  ),
                  GestureDetector(
                    onTap: onRegister,
                    child: Text(
                      t.auth.login.joinUs,
                      style: context.bold14.primaryLight,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
