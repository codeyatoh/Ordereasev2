import 'package:flutter/material.dart' hide BoxShadow, BoxDecoration;
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';
import 'package:flutter_lucide/flutter_lucide.dart';

import 'package:orderease/theme/app_theme.dart';
import 'package:orderease/widgets/common/neumorphic_switch.dart';
import 'package:orderease/widgets/navigation/transparent_app_bar.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // State
  bool _pushNotifications = true;
  bool _emailNotifications = true;
  bool _smsNotifications = false;
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLightest,
      appBar: const TransparentAppBar(title: 'Settings', showBackButton: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildSection(
              title: 'Notifications',
              items: [
                _buildToggleItem(
                  icon: LucideIcons.bell,
                  label: 'Push Notifications',
                  value: _pushNotifications,
                  onChanged: (v) => setState(() => _pushNotifications = v),
                ),
                _buildToggleItem(
                  icon: LucideIcons.mail,
                  label: 'Email Notifications',
                  value: _emailNotifications,
                  onChanged: (v) => setState(() => _emailNotifications = v),
                ),
                _buildToggleItem(
                  icon: LucideIcons.message_square,
                  label: 'SMS Notifications',
                  value: _smsNotifications,
                  onChanged: (v) => setState(() => _smsNotifications = v),
                  isLast: true,
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildSection(
              title: 'Account',
              items: [
                _buildNavigationItem(
                  icon: LucideIcons.lock,
                  label: 'Change Password',
                  onTap: () {},
                ),
                _buildNavigationItem(
                  icon: LucideIcons.mail,
                  label: 'Email Address',
                  subtitle: 'john.doe@example.com',
                  onTap: () {},
                  isLast: true,
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildSection(
              title: 'App Preferences',
              items: [
                _buildNavigationItem(
                  icon: LucideIcons.globe,
                  label: 'Language',
                  subtitle: 'English',
                  onTap: () {},
                ),
                _buildToggleItem(
                  icon: LucideIcons.moon,
                  label: 'Dark Mode',
                  value: _darkMode,
                  onChanged: (v) => setState(() => _darkMode = v),
                  isLast: true,
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildSection(
              title: 'About',
              items: [
                _buildInfoItem(
                  icon: LucideIcons.info,
                  label: 'App Version',
                  subtitle: '1.0.0',
                ),
                _buildNavigationItem(
                  icon: LucideIcons.file_text,
                  label: 'Terms of Service',
                  onTap: () {},
                ),
                _buildNavigationItem(
                  icon: LucideIcons.shield,
                  label: 'Privacy Policy',
                  onTap: () {},
                  isLast: true,
                ),
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required List<Widget> items}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 12),
          child: Text(
            title,
            style: AppTheme.textStyle.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.grey[500],
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppTheme.backgroundLightest,
            borderRadius: BorderRadius.circular(24),
            boxShadow: const <BoxShadow>[
              BoxShadow(
                color: AppTheme.shadowDark,
                offset: Offset(8, 8),
                blurRadius: 16,
              ),
              BoxShadow(
                color: AppTheme.shadowLight,
                offset: Offset(-8, -8),
                blurRadius: 16,
              ),
            ],
          ),
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _buildToggleItem({
    required IconData icon,
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
    bool isLast = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(
                bottom: BorderSide(
                  color: const Color(0xFFD4C4B0).withValues(alpha: 0.5),
                ),
              ),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppTheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: AppTheme.textStyle.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
          NeumorphicSwitch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }

  Widget _buildNavigationItem({
    required IconData icon,
    required String label,
    String? subtitle,
    required VoidCallback onTap,
    bool isLast = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: isLast
              ? null
              : Border(
                  bottom: BorderSide(
                    color: const Color(0xFFD4C4B0).withValues(alpha: 0.5),
                  ),
                ),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: AppTheme.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: AppTheme.textStyle.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: AppTheme.textStyle.copyWith(
                        fontSize: 12,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Icon(LucideIcons.chevron_right, size: 20, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem({
    required IconData icon,
    required String label,
    required String subtitle,
    bool isLast = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(
                bottom: BorderSide(
                  color: const Color(0xFFD4C4B0).withValues(alpha: 0.5),
                ),
              ),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppTheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: AppTheme.textStyle.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
          Text(
            subtitle,
            style: AppTheme.textStyle.copyWith(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }
}
