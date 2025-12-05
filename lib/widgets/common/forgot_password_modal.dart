import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:orderease/theme/app_theme.dart';
import 'package:orderease/widgets/common/primary_button.dart';

class ForgotPasswordModal extends StatefulWidget {
  final VoidCallback onClose;

  const ForgotPasswordModal({super.key, required this.onClose});

  @override
  State<ForgotPasswordModal> createState() => _ForgotPasswordModalState();
}

class _ForgotPasswordModalState extends State<ForgotPasswordModal> {
  final TextEditingController _emailController = TextEditingController();
  bool _isLoading = false;
  bool _isSuccess = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _isSuccess = true;
        });

        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) {
            widget.onClose();
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Backdrop
        GestureDetector(
          onTap: widget.onClose,
          child: Container(color: Colors.black.withValues(alpha: 0.4)),
        ),
        // Modal
        Center(
          child: Material(
            color: Colors.transparent,
            child: Container(
              width: MediaQuery.of(context).size.width * 0.9,
              constraints: const BoxConstraints(maxWidth: 400),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.backgroundLightest,
                borderRadius: BorderRadius.circular(24),
                boxShadow: const [
                  BoxShadow(
                    color: AppTheme.shadowDark,
                    offset: Offset(12, 12),
                    blurRadius: 24,
                  ),
                  BoxShadow(
                    color: AppTheme.shadowLight,
                    offset: Offset(-12, -12),
                    blurRadius: 24,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: widget.onClose,
                      child: Icon(
                        LucideIcons.x,
                        color: AppTheme.primary.withValues(alpha: 0.6),
                      ),
                    ),
                  ),
                  if (!_isSuccess) ...[
                    Text(
                      'Forgot Password?',
                      style: AppTheme.textStyle.copyWith(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Enter your email address and we'll send you a link to reset your password.",
                      textAlign: TextAlign.center,
                      style: AppTheme.textStyle.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 4,
                      ),
                      decoration: AppTheme.neumorphicInputDecoration(),
                      child: Row(
                        children: [
                          Icon(
                            LucideIcons.mail,
                            color: AppTheme.primary.withValues(alpha: 0.6),
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: _emailController,
                              style: AppTheme.textStyle,
                              decoration: InputDecoration(
                                hintText: 'Email address',
                                hintStyle: AppTheme.textStyle.copyWith(
                                  color: Colors.grey,
                                ),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    PrimaryButton(
                      text: 'Send Reset Link',
                      onClick: _handleSubmit,
                      isLoading: _isLoading,
                      disabled: _emailController.text.isEmpty || _isLoading,
                    ),
                  ] else ...[
                    Container(
                      width: 64,
                      height: 64,
                      decoration: AppTheme.neumorphicDecoration(
                        borderRadius: 32,
                      ),
                      child: const Icon(
                        LucideIcons.check,
                        color: AppTheme.primary,
                        size: 32,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Email Sent!',
                      style: AppTheme.textStyle.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Check your inbox for password reset instructions.',
                      textAlign: TextAlign.center,
                      style: AppTheme.textStyle.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
