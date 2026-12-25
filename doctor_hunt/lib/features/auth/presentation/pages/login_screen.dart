import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routes/app_routes.dart';
import '../../../../core/utils/snack_bar_helper.dart';
import '../../../../core/widgets/widgets.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../widgets/login_form.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthCubit>().login(
      email: _emailCtrl.text.trim(),
      password: _passwordCtrl.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthErrorState) {
            SnackBarHelper.showError(context, state.error);
          } else if (state is AuthPasswordResetSuccessState) {
            SnackBarHelper.showSuccess(context, state.message);
          } else if (state is AuthLoginSuccessState) {
            context.go(AppRoutes.home);
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoadingState;
          return LoginForm(
            formKey: _formKey,
            emailController: _emailCtrl,
            passwordController: _passwordCtrl,
            isLoading: isLoading,
            onLogin: _login,
            onGoogleTap: () => context.read<AuthCubit>().loginWithGoogle(),
            onForgotPassword: (email) =>
                context.read<AuthCubit>().sendPasswordResetEmail(email),
            onBack: () => context.go(AppRoutes.role),
            onRegister: () => context.go(AppRoutes.register),
          );
        },
      ),
    );
  }
}
