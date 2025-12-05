import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:orderease/theme/app_theme.dart';

class TransparentAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final int cartItemCount;
  final bool useScriptFont;

  const TransparentAppBar({
    super.key,
    required this.title,
    this.showBackButton = false,
    this.cartItemCount = 0,
    this.useScriptFont = false,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        color: Colors.transparent,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                if (showBackButton)
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: Container(
                      margin: const EdgeInsets.only(right: 12),
                      padding: const EdgeInsets.all(8),
                      decoration: AppTheme.neumorphicDecoration(
                        borderRadius: 50,
                      ),
                      child: const Icon(
                        LucideIcons.arrow_left,
                        color: AppTheme.primary,
                        size: 24,
                      ),
                    ),
                  ),
                Text(
                  title,
                  style: useScriptFont
                      ? AppTheme.displayStyle.copyWith(fontSize: 32)
                      : AppTheme.textStyle.copyWith(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                ),
              ],
            ),
            GestureDetector(
              onTap: () => context.push('/cart'),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: AppTheme.neumorphicDecoration(borderRadius: 50),
                    child: const Icon(
                      LucideIcons.shopping_cart,
                      color: AppTheme.primary,
                      size: 24,
                    ),
                  ),
                  if (cartItemCount > 0)
                    Positioned(
                      top: -4,
                      right: -4,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppTheme.primary,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.shadowDark.withValues(alpha: 0.5),
                              offset: const Offset(2, 2),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 20,
                          minHeight: 20,
                        ),
                        child: Center(
                          child: Text(
                            cartItemCount > 9 ? '9+' : cartItemCount.toString(),
                            style: AppTheme.textStyle.copyWith(
                              color: AppTheme.backgroundLightest,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(80);
}
