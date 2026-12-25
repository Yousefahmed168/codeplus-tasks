import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/utils/snack_bar_helper.dart';
import '../../../../core/widgets/password_text_form_field.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../i18n/strings.g.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../widgets/register_header.dart';
import '../widgets/register_terms_row.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmPasswordCtrl = TextEditingController();
  bool _agreeToTerms = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmPasswordCtrl.dispose();
    super.dispose();
  }

  void _register() {
    if (!_formKey.currentState!.validate()) return;
    if (!_agreeToTerms) {
      SnackBarHelper.showError(context, t.auth.register.acceptTermsError);
      return;
    }
    context.read<AuthCubit>().registerPatient(
      name: _nameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      password: _passwordCtrl.text,
      phone: '',
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthErrorState) {
            SnackBarHelper.showError(context, state.error);
          } else if (state is AuthSuccessState) {
            context.go(AppRoutes.home);
          } else if (state is AuthLoginSuccessState) {
            // Emitted after Google sign-in on the register screen
            if (state.roleName == null) {
              context.go(AppRoutes.role);
            } else {
              context.go(AppRoutes.home);
            }
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoadingState;
          return Container(
            padding: EdgeInsets.all(24.r),
            child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  RegisterHeader(
                    isLoading: isLoading,
                    onGoogleTap: () =>
                        context.read<AuthCubit>().loginWithGoogle(),
                  ),
                  CustomTextFormField(
                    controller: _nameCtrl,
                    hintText: t.common.name,
                    keyboardType: TextInputType.name,
                    validator: (v) {
                      if (v == null || v.isEmpty) {
                        return t.common.validation.enterName;
                      }
                      return null;
                    },
                  ),
                  16.verticalSpace,
                  CustomTextFormField(
                    controller: _emailCtrl,
                    hintText: t.common.email,
                    keyboardType: TextInputType.emailAddress,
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
                    controller: _passwordCtrl,
                    hintText: t.common.password,
                    validator: (v) {
                      if (v == null || v.isEmpty) {
                        return t.common.validation.enterPassword;
                      }
                      if (v.length < 6) return t.common.validation.minPassword;
                      return null;
                    },
                  ),
                  16.verticalSpace,
                  PasswordTextFormField(
                    controller: _confirmPasswordCtrl,
                    hintText: t.common.confirmPassword,
                    validator: (v) {
                      if (v == null || v.isEmpty) {
                        return t.common.validation.enterConfirmPassword;
                      }
                      if (v != _passwordCtrl.text) {
                        return t.common.validation.passwordsDoNotMatch;
                      }
                      return null;
                    },
                  ),
                  16.verticalSpace,
                  RegisterTermsRow(
                    agreed: _agreeToTerms,
                    onChanged: (value) =>
                        setState(() => _agreeToTerms = value),
                  ),
                  28.verticalSpace,
                  MainButton(
                    text: isLoading
                        ? t.auth.register.creatingAccount
                        : t.auth.register.submitBtn,
                    onPressed: isLoading ? null : _register,
                  ),
                  40.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        t.auth.register.haveAccount,
                        style: context.regular14.textSecondary,
                      ),
                      GestureDetector(
                        onTap: () => context.go(AppRoutes.login),
                        child: Text(
                          t.auth.register.loginLink,
                          style: context.medium14Primary,
                        ),
                      ),
                    ],
                  ),
                  24.verticalSpace,
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
