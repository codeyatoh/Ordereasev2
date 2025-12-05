import 'package:flutter/material.dart';
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart' as inset;
import 'package:orderease/theme/app_theme.dart';

class NeumorphicSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const NeumorphicSwitch({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 48,
        height: 24,
        decoration: inset.BoxDecoration(
          color: AppTheme.backgroundLightest,
          borderRadius: BorderRadius.circular(12),
          boxShadow: value
              ? [
                  const inset.BoxShadow(
                    color: AppTheme.shadowDark,
                    offset: Offset(2, 2),
                    blurRadius: 4,
                    inset: true,
                  ),
                  const inset.BoxShadow(
                    color: AppTheme.shadowLight,
                    offset: Offset(-2, -2),
                    blurRadius: 4,
                    inset: true,
                  ),
                ]
              : [
                  const inset.BoxShadow(
                    color: AppTheme.shadowDark,
                    offset: Offset(4, 4),
                    blurRadius: 8,
                  ),
                  const inset.BoxShadow(
                    color: AppTheme.shadowLight,
                    offset: Offset(-4, -4),
                    blurRadius: 8,
                  ),
                ],
        ),
        child: Stack(
          children: [
            AnimatedAlign(
              duration: const Duration(milliseconds: 200),
              alignment: value ? Alignment.centerRight : Alignment.centerLeft,
              curve: Curves.easeInOut,
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: inset.BoxDecoration(
                    color: value ? Colors.black : const Color(0xFFD4C4B0),
                    shape: BoxShape.circle,
                    boxShadow: const [
                      inset.BoxShadow(
                        color: Colors.black12,
                        offset: Offset(1, 1),
                        blurRadius: 2,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
