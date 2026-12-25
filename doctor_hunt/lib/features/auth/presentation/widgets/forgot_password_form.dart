import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../../../../core/widgets/main_button.dart';
import '../../../../i18n/strings.g.dart';
import 'forgot_password_error_box.dart';
import 'forgot_password_header.dart';

/// Email form for requesting a password reset link.
class ForgotPasswordForm extends StatefulWidget {
  const ForgotPasswordForm({
    super.key,
    required this.initialEmail,
    required this.isLoading,
    required this.onSubmit,
    required this.onBack,
    this.errorMessage,
  });

  final String initialEmail;
  final bool isLoading;
  final ValueChanged<String> onSubmit;
  final VoidCallback onBack;
  final String? errorMessage;

  @override
  State<ForgotPasswordForm> createState() => _ForgotPasswordFormState();
}

class _ForgotPasswordFormState extends State<ForgotPasswordForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailCtrl;

  @override
  void initState() {
    super.initState();
    _emailCtrl = TextEditingController(text: widget.initialEmail);
  }

  @override
  void didUpdateWidget(covariant ForgotPasswordForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_emailCtrl.text.trim().isEmpty && widget.initialEmail.isNotEmpty) {
      _emailCtrl.text = widget.initialEmail;
    }
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    widget.onSubmit(_emailCtrl.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(24.r),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ForgotPasswordHeader(
                onBack: widget.onBack,
                subtitle: t.auth.forgotPassword.subtitle,
              ),
              28.verticalSpace,
              CustomTextFormField(
                controller: _emailCtrl,
                hintText: t.common.email,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                prefixIcon: Icon(
                  MyIcons.emailOutlined,
                  color: AppColors.textHint,
                  size: 20.r,
                ),
                validator: (value) {
                  final email = value?.trim() ?? '';
                  if (email.isEmpty) {
                    return t.common.validation.enterEmail;
                  }
                  if (!email.isValidEmail) {
                    return t.common.validation.validEmail;
                  }
                  return null;
                },
              ),
              if (widget.errorMessage != null) ...[
                12.verticalSpace,
                ForgotPasswordErrorBox(message: widget.errorMessage!),
              ],
              28.verticalSpace,
              MainButton(
                text: widget.isLoading
                    ? t.auth.forgotPassword.sending
                    : t.auth.forgotPassword.send,
                onPressed: widget.isLoading ? null : _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
