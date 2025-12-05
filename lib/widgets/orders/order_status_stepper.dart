import 'package:flutter/material.dart' hide BoxShadow, BoxDecoration;
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';
import 'package:orderease/theme/app_theme.dart';
import 'package:orderease/utils/order_history_data.dart';

class OrderStatusStepper extends StatefulWidget {
  final OrderStatus currentStatus;

  const OrderStatusStepper({super.key, required this.currentStatus});

  @override
  State<OrderStatusStepper> createState() => _OrderStatusStepperState();
}

class _OrderStatusStepperState extends State<OrderStatusStepper>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.5,
    ).animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  int _getStatusIndex(OrderStatus status) {
    return OrderStatus.values.indexOf(status);
  }

  @override
  Widget build(BuildContext context) {
    final steps = [
      {
        'status': OrderStatus.received,
        'label': 'Received',
        'icon': LucideIcons.check,
      },
      {
        'status': OrderStatus.preparing,
        'label': 'Preparing',
        'icon': LucideIcons.coffee,
      },
      {
        'status': OrderStatus.ready,
        'label': 'Ready',
        'icon': LucideIcons.package,
      },
      {
        'status': OrderStatus.completed,
        'label': 'Complete',
        'icon': LucideIcons.check,
      },
    ];

    final currentIndex = _getStatusIndex(widget.currentStatus);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          // Progress Bar Background
          Positioned(
            top: 20,
            left: 0,
            right: 0,
            child: Container(
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.backgroundLightest,
                borderRadius: BorderRadius.circular(2),
                boxShadow: const [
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
            ),
          ),
          // Animated Progress Bar
          Positioned(
            top: 20,
            left: 0,
            right: 0,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final progress = currentIndex / (steps.length - 1);
                return Align(
                  alignment: Alignment.centerLeft,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 800),
                    curve: Curves.easeInOut,
                    width: width * progress,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppTheme.primary,
                      borderRadius: BorderRadius.circular(2),
                      boxShadow: const <BoxShadow>[],
                    ),
                  ),
                );
              },
            ),
          ),
          // Steps
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: steps.asMap().entries.map((entry) {
              final index = entry.key;
              final step = entry.value;
              // final status = step['status'] as OrderStatus;
              final label = step['label'] as String;
              final icon = step['icon'] as IconData;
              final isCompleted = index <= currentIndex;
              final isCurrent = index == currentIndex;

              return Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      if (isCurrent)
                        FadeTransition(
                          opacity: Tween<double>(
                            begin: 0.3,
                            end: 0.0,
                          ).animate(_pulseController),
                          child: ScaleTransition(
                            scale: _pulseAnimation,
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppTheme.primary.withValues(alpha: 0.2),
                              ),
                            ),
                          ),
                        ),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: isCompleted
                              ? AppTheme.backgroundLightest
                              : AppTheme.backgroundLightest,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: isCompleted
                              ? [
                                  const BoxShadow(
                                    color: AppTheme.shadowDark,
                                    offset: Offset(6, 6),
                                    blurRadius: 12,
                                  ),
                                  const BoxShadow(
                                    color: AppTheme.shadowLight,
                                    offset: Offset(-6, -6),
                                    blurRadius: 12,
                                  ),
                                ]
                              : [
                                  const BoxShadow(
                                    color: AppTheme.shadowDark,
                                    offset: Offset(3, 3),
                                    blurRadius: 6,
                                    inset: true,
                                  ),
                                  const BoxShadow(
                                    color: AppTheme.shadowLight,
                                    offset: Offset(-3, -3),
                                    blurRadius: 6,
                                    inset: true,
                                  ),
                                ],
                        ),
                        child: Icon(
                          icon,
                          size: 20,
                          color: isCompleted
                              ? AppTheme.primary
                              : AppTheme.primary.withValues(alpha: 0.4),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    label,
                    style: AppTheme.textStyle.copyWith(
                      fontSize: 12,
                      fontWeight: isCompleted
                          ? FontWeight.w600
                          : FontWeight.normal,
                      color: isCompleted
                          ? AppTheme.primary
                          : AppTheme.primary.withValues(alpha: 0.5),
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
