import 'package:flutter/material.dart' hide BoxShadow, BoxDecoration;
import 'package:go_router/go_router.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';
import 'package:orderease/theme/app_theme.dart';

class BottomNavbar extends StatelessWidget {
  const BottomNavbar({super.key});

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();

    final navItems = [
      {'path': '/home', 'icon': LucideIcons.house, 'label': 'Home'},
      {'path': '/orders', 'icon': LucideIcons.clock, 'label': 'Order Tracking'},
      {'path': '/profile', 'icon': LucideIcons.user, 'label': 'Profile'},
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: const BoxDecoration(
        color: AppTheme.backgroundLightest,
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowLight,
            offset: Offset(-8, -8),
            blurRadius: 16,
          ),
          BoxShadow(
            color: AppTheme.shadowDark,
            offset: Offset(8, 8),
            blurRadius: 16,
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: navItems.map((item) {
            final isActive = location == item['path'];
            final IconData icon = item['icon'] as IconData;
            final String label = item['label'] as String;
            final String path = item['path'] as String;

            return GestureDetector(
              onTap: () => context.go(path),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: isActive
                      ? [
                          const BoxShadow(
                            color: AppTheme.shadowDark,
                            offset: Offset(4, 4),
                            blurRadius: 8,
                            inset: true,
                          ),
                          const BoxShadow(
                            color: AppTheme.shadowLight,
                            offset: Offset(-4, -4),
                            blurRadius: 8,
                            inset: true,
                          ),
                        ]
                      : const <BoxShadow>[],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      icon,
                      size: 24,
                      color: isActive
                          ? AppTheme.primary
                          : AppTheme.primary.withValues(alpha: 0.6),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      label,
                      style: AppTheme.textStyle.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: isActive
                            ? AppTheme.primary
                            : AppTheme.primary.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
