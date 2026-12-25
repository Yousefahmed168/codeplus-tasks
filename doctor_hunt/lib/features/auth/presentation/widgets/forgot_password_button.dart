import 'package:flutter/material.dart';

import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';

/// Text action that opens the forgot-password screen.
class ForgotPasswordButton extends StatelessWidget {
  const ForgotPasswordButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        t.auth.login.forgotPassword,
        style: context.semiBold14.primary,
      ),
    );
  }
}
