import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/routes/app_routes.dart';
import '../../../../core/utils/snack_bar_helper.dart';
import '../../../../core/widgets/widgets.dart';
import '../cubit/admin_login_cubit.dart';
import '../cubit/admin_login_state.dart';
import '../widgets/admin_login_form.dart';

class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key});

  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  static const String _rememberMeKey = 'admin_remember_me';
  static const String _savedEmailKey = 'admin_saved_email';

  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _rememberMe = false;

  @override
  void initState() {
    super.initState();
    _restoreRememberMe();
  }

  Future<void> _restoreRememberMe() async {
    final prefs = await SharedPreferences.getInstance();
    final remember = prefs.getBool(_rememberMeKey) ?? false;
    final savedEmail = prefs.getString(_savedEmailKey);
    if (!mounted) return;
    setState(() {
      _rememberMe = remember;
      if (remember && savedEmail != null && savedEmail.isNotEmpty) {
        _emailCtrl.text = savedEmail;
      }
    });
  }

  Future<void> _persistRememberMe() async {
    final prefs = await SharedPreferences.getInstance();
    if (_rememberMe) {
      await prefs.setBool(_rememberMeKey, true);
      await prefs.setString(_savedEmailKey, _emailCtrl.text.trim());
    } else {
      await prefs.remove(_rememberMeKey);
      await prefs.remove(_savedEmailKey);
    }
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  void _login(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;
    _persistRememberMe();
    context.read<AdminLoginCubit>().login(
      _emailCtrl.text.trim(),
      _passwordCtrl.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AdminLoginCubit(),
      child: BlocConsumer<AdminLoginCubit, AdminLoginState>(
        listener: (context, state) {
          if (state is AdminLoginSuccess) {
            context.go(AppRoutes.adminMain);
          } else if (state is AdminLoginError) {
            SnackBarHelper.showError(context, state.message);
          }
        },
        builder: (context, state) {
          final isLoading = state is AdminLoginLoading;
          return AppBackground(
            child: Container(
              padding: EdgeInsets.all(24.r),
              child: AdminLoginForm(
                formKey: _formKey,
                emailController: _emailCtrl,
                passwordController: _passwordCtrl,
                rememberMe: _rememberMe,
                isLoading: isLoading,
                onRememberChanged: (v) => setState(() => _rememberMe = v),
                onSubmit: () => _login(context),
                onForgotPassword: () => context.push(
                  AppRoutes.forgotPasswordWithEmail(_emailCtrl.text),
                ),
                onBack: () => context.go(AppRoutes.role),
              ),
            ),
          );
        },
      ),
    );
  }
}
