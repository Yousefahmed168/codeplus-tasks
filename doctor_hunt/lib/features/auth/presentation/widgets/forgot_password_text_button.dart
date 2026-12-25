import 'package:flutter/material.dart';

import '../../../../core/theme/style_atoms.dart';

/// Secondary text action used in the forgot-password flow.
class ForgotPasswordTextButton extends StatelessWidget {
  const ForgotPasswordTextButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isEnabled = true,
  });

  final String label;
  final VoidCallback onPressed;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: isEnabled ? onPressed : null,
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: isEnabled
            ? context.semiBold14.primary
            : context.semiBold14.textHint,
      ),
    );
  }
}
