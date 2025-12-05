import 'package:flutter/material.dart' hide BoxShadow, BoxDecoration;
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';
import 'package:orderease/theme/app_theme.dart';
import 'package:orderease/widgets/common/fade_slide_transition.dart';

class DeliveryMethodSelector extends StatelessWidget {
  final String selectedMethod; // 'pickup' or 'delivery'
  final Function(String) onSelect;

  const DeliveryMethodSelector({
    super.key,
    required this.selectedMethod,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return FadeSlideTransition(
      delay: const Duration(milliseconds: 100),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: AppTheme.neumorphicDecoration(borderRadius: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Delivery Method',
              style: AppTheme.textStyle.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => onSelect('pickup'),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.all(16),
                      decoration: AppTheme.neumorphicDecoration(
                        isPressed: selectedMethod == 'pickup',
                        borderRadius: 16,
                      ),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration:
                                AppTheme.neumorphicDecoration(
                                  isPressed: selectedMethod != 'pickup',
                                  borderRadius: 50,
                                ).copyWith(
                                  boxShadow: selectedMethod == 'pickup'
                                      ? const <BoxShadow>[
                                          BoxShadow(
                                            color: AppTheme.shadowDark,
                                            offset: Offset(4, 4),
                                            blurRadius: 8,
                                          ),
                                          BoxShadow(
                                            color: AppTheme.shadowLight,
                                            offset: Offset(-4, -4),
                                            blurRadius: 8,
                                          ),
                                        ]
                                      : const <BoxShadow>[
                                          BoxShadow(
                                            color: AppTheme.shadowDark,
                                            offset: Offset(2, 2),
                                            blurRadius: 4,
                                            inset: true,
                                          ),
                                          BoxShadow(
                                            color: AppTheme.shadowLight,
                                            offset: Offset(-2, -2),
                                            blurRadius: 4,
                                            inset: true,
                                          ),
                                        ],
                                ),
                            child: Icon(
                              LucideIcons.package,
                              color: AppTheme.primary.withValues(
                                alpha: selectedMethod == 'pickup' ? 1.0 : 0.6,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Pickup',
                            style: AppTheme.textStyle.copyWith(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Get it yourself',
                            style: AppTheme.textStyle.copyWith(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: () => onSelect('delivery'),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.all(16),
                      decoration: AppTheme.neumorphicDecoration(
                        isPressed: selectedMethod == 'delivery',
                        borderRadius: 16,
                      ),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration:
                                AppTheme.neumorphicDecoration(
                                  borderRadius: 50,
                                ).copyWith(
                                  boxShadow: selectedMethod == 'delivery'
                                      ? const <BoxShadow>[
                                          BoxShadow(
                                            color: AppTheme.shadowDark,
                                            offset: Offset(4, 4),
                                            blurRadius: 8,
                                          ),
                                          BoxShadow(
                                            color: AppTheme.shadowLight,
                                            offset: Offset(-4, -4),
                                            blurRadius: 8,
                                          ),
                                        ]
                                      : const <BoxShadow>[
                                          BoxShadow(
                                            color: AppTheme.shadowDark,
                                            offset: Offset(2, 2),
                                            blurRadius: 4,
                                            inset: true,
                                          ),
                                          BoxShadow(
                                            color: AppTheme.shadowLight,
                                            offset: Offset(-2, -2),
                                            blurRadius: 4,
                                            inset: true,
                                          ),
                                        ],
                                ),
                            child: Icon(
                              LucideIcons.truck,
                              color: AppTheme.primary.withValues(
                                alpha: selectedMethod == 'delivery' ? 1.0 : 0.6,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Delivery',
                            style: AppTheme.textStyle.copyWith(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'To your door',
                            style: AppTheme.textStyle.copyWith(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
