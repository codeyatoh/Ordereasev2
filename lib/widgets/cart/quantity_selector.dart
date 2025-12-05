import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:orderease/theme/app_theme.dart';

class QuantitySelector extends StatelessWidget {
  final int quantity;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;

  const QuantitySelector({
    super.key,
    required this.quantity,
    required this.onIncrease,
    required this.onDecrease,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: onDecrease,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: AppTheme.neumorphicDecoration(borderRadius: 50),
            child: const Icon(
              LucideIcons.minus,
              size: 16,
              color: AppTheme.primary,
            ),
          ),
        ),
        SizedBox(
          width: 40,
          child: Text(
            quantity.toString(),
            textAlign: TextAlign.center,
            style: AppTheme.textStyle.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        GestureDetector(
          onTap: onIncrease,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: AppTheme.neumorphicDecoration(borderRadius: 50),
            child: const Icon(
              LucideIcons.plus,
              size: 16,
              color: AppTheme.primary,
            ),
          ),
        ),
      ],
    );
  }
}
