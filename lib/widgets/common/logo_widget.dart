import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:orderease/theme/app_theme.dart';

class LogoWidget extends StatelessWidget {
  final double size;
  final double iconSize;

  const LogoWidget({super.key, this.size = 120, this.iconSize = 60});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: AppTheme.neumorphicDecoration(
        borderRadius: size / 2,
        color: AppTheme.backgroundLightest,
      ),
      child: Center(
        child: Icon(
          LucideIcons.chef_hat,
          size: iconSize,
          color: AppTheme.primary,
        ),
      ),
    );
  }
}
