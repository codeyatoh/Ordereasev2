import 'package:flutter/material.dart';
import 'package:orderease/theme/app_theme.dart';

class PrimaryButton extends StatefulWidget {
  final String text;
  final VoidCallback onClick;
  final bool isLoading;
  final bool disabled;
  final Widget? icon;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onClick,
    this.isLoading = false,
    this.disabled = false,
    this.icon,
  });

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.98).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) =>
          !widget.disabled && !widget.isLoading ? _controller.forward() : null,
      onTapUp: (_) =>
          !widget.disabled && !widget.isLoading ? _controller.reverse() : null,
      onTapCancel: () =>
          !widget.disabled && !widget.isLoading ? _controller.reverse() : null,
      onTap: () {
        if (!widget.disabled && !widget.isLoading) {
          widget.onClick();
        }
      },
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          decoration:
              AppTheme.neumorphicDecoration(
                color: AppTheme.backgroundLightest,
                borderRadius: 24,
              ).copyWith(
                boxShadow: widget.disabled
                    ? [] // No shadow if disabled
                    : null, // Use default neumorphic shadow
              ),
          child: Center(
            child: widget.isLoading
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppTheme.primary,
                      ),
                    ),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (widget.icon != null) ...[
                        widget.icon!,
                        const SizedBox(width: 8),
                      ],
                      Text(
                        widget.text,
                        style: AppTheme.textStyle.copyWith(
                          fontWeight: FontWeight.w600,
                          color: widget.disabled
                              ? AppTheme.primary.withValues(alpha: 0.5)
                              : AppTheme.primary,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
