import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:orderease/theme/app_theme.dart';
import 'package:orderease/widgets/common/primary_button.dart';
import 'package:orderease/widgets/navigation/bottom_navbar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLightest,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 24),
              Container(
                width: 100,
                height: 100,
                decoration: AppTheme.neumorphicDecoration(borderRadius: 50),
                child: Center(
                  child: Text(
                    'JD',
                    style: AppTheme.displayStyle.copyWith(
                      fontSize: 32,
                      color: AppTheme.primary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'John Doe',
                style: AppTheme.textStyle.copyWith(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'john.doe@example.com',
                style: AppTheme.textStyle.copyWith(color: Colors.grey[600]),
              ),
              const SizedBox(height: 32),
              _buildMenuItem(
                context,
                icon: LucideIcons.shopping_bag,
                label: 'Order History',
                onTap: () => context.push('/order-history'),
              ),
              const SizedBox(height: 16),
              _buildMenuItem(
                context,
                icon: LucideIcons.heart,
                label: 'Favorites',
                onTap: () => context.push('/favorites'),
              ),
              const SizedBox(height: 16),
              _buildMenuItem(
                context,
                icon: LucideIcons.map_pin,
                label: 'Saved Addresses',
                onTap: () => context.push('/saved-addresses'),
              ),
              const SizedBox(height: 16),
              _buildMenuItem(
                context,
                icon: LucideIcons.settings,
                label: 'Settings',
                onTap: () => context.push('/settings'),
              ),
              const SizedBox(height: 32),
              PrimaryButton(
                text: 'Sign Out',
                onClick: () =>
                    context.go('/login'), // In a real app, clear session first
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const BottomNavbar(),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: AppTheme.neumorphicDecoration(borderRadius: 16),
        child: Row(
          children: [
            Icon(icon, color: AppTheme.primary, size: 20),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                label,
                style: AppTheme.textStyle.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ),
            const Icon(LucideIcons.chevron_right, color: Colors.grey, size: 20),
          ],
        ),
      ),
    );
  }
}
