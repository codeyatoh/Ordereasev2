import 'package:flutter/material.dart' hide BoxShadow, BoxDecoration;
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';
import 'package:orderease/theme/app_theme.dart';
import 'package:orderease/utils/address_data.dart';
import 'package:orderease/widgets/common/fade_slide_transition.dart';

class SavedAddressSelector extends StatelessWidget {
  final String selectedAddressId;
  final Function(String) onSelect;

  const SavedAddressSelector({
    super.key,
    required this.selectedAddressId,
    required this.onSelect,
  });

  IconData _getAddressIcon(String label) {
    switch (label.toLowerCase()) {
      case 'home':
        return LucideIcons.house;
      case 'office':
        return LucideIcons.briefcase;
      default:
        return LucideIcons.map_pin;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FadeSlideTransition(
      delay: const Duration(milliseconds: 200),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: AppTheme.neumorphicDecoration(borderRadius: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  LucideIcons.map_pin,
                  color: AppTheme.primary,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  'Delivery Address',
                  style: AppTheme.textStyle.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Column(
              children: savedAddresses.asMap().entries.map((entry) {
                final index = entry.key;
                final address = entry.value;
                final isSelected = selectedAddressId == address.id;
                final icon = _getAddressIcon(address.label);

                return FadeSlideTransition(
                  delay: Duration(milliseconds: 300 + (index * 50)),
                  offset: const Offset(-0.1, 0),
                  child: GestureDetector(
                    onTap: () => onSelect(address.id),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: AppTheme.neumorphicDecoration(
                        isPressed: isSelected,
                        borderRadius: 16,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.only(top: 4, right: 12),
                            width: 16,
                            height: 16,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: const <BoxShadow>[],
                              border: Border.all(
                                color: isSelected
                                    ? AppTheme.primary
                                    : Colors.grey,
                                width: 1,
                              ),
                            ),
                            child: isSelected
                                ? Center(
                                    child: Container(
                                      width: 8,
                                      height: 8,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: AppTheme.primary,
                                        boxShadow: <BoxShadow>[],
                                      ),
                                    ),
                                  )
                                : null,
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      icon,
                                      size: 16,
                                      color: AppTheme.primary,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      address.label,
                                      style: AppTheme.textStyle.copyWith(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                      ),
                                    ),
                                    if (address.isDefault) ...[
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppTheme.backgroundLightest,
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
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
                                        child: Row(
                                          children: [
                                            const Icon(
                                              LucideIcons.star,
                                              size: 12,
                                              color: AppTheme.primary,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              'Default',
                                              style: AppTheme.textStyle
                                                  .copyWith(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w600,
                                                    color: AppTheme.primary,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  address.name,
                                  style: AppTheme.textStyle.copyWith(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                Text(
                                  address.phone,
                                  style: AppTheme.textStyle.copyWith(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  getFullAddress(address),
                                  style: AppTheme.textStyle.copyWith(
                                    fontSize: 12,
                                    color: Colors.grey[500],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () {
                // Handle add new address
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: AppTheme.neumorphicDecoration(borderRadius: 16),
                child: Center(
                  child: Text(
                    '+ Add New Address',
                    style: AppTheme.textStyle.copyWith(
                      color: AppTheme.primary,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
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
