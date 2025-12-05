import 'package:flutter/material.dart' hide BoxShadow, BoxDecoration;
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';
import 'package:orderease/theme/app_theme.dart';
import 'package:orderease/utils/address_data.dart';
import 'package:orderease/widgets/addresses/address_form_modal.dart';
import 'package:orderease/widgets/navigation/transparent_app_bar.dart';

class SavedAddressesScreen extends StatefulWidget {
  const SavedAddressesScreen({super.key});

  @override
  State<SavedAddressesScreen> createState() => _SavedAddressesScreenState();
}

class _SavedAddressesScreenState extends State<SavedAddressesScreen> {
  bool _showAddressModal = false;
  SavedAddress? _editingAddress;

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
    return Scaffold(
      backgroundColor: AppTheme.backgroundLightest,
      appBar: const TransparentAppBar(
        title: 'Saved Addresses',
        showBackButton: true,
      ),
      body: Stack(
        children: [
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: savedAddresses.length + 1,
            itemBuilder: (context, index) {
              if (index == savedAddresses.length) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _editingAddress = null;
                      _showAddressModal = true;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: AppTheme.neumorphicDecoration(borderRadius: 24),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(LucideIcons.plus, color: AppTheme.primary),
                        const SizedBox(width: 8),
                        Text(
                          'Add New Address',
                          style: AppTheme.textStyle.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              final address = savedAddresses[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(24),
                decoration: AppTheme.neumorphicDecoration(borderRadius: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              _getAddressIcon(address.label),
                              color: AppTheme.primary,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              address.label,
                              style: AppTheme.textStyle.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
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
                                  borderRadius: BorderRadius.circular(12),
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
                                child: Text(
                                  'Default',
                                  style: AppTheme.textStyle.copyWith(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.primary,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _editingAddress = address;
                                  _showAddressModal = true;
                                });
                              },
                              child: Icon(
                                LucideIcons.pencil,
                                size: 18,
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(width: 16),
                            GestureDetector(
                              onTap: () {
                                // Handle delete
                              },
                              child: const Icon(
                                LucideIcons.trash,
                                size: 18,
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      address.name,
                      style: AppTheme.textStyle.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      address.phone,
                      style: AppTheme.textStyle.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      getFullAddress(address),
                      style: AppTheme.textStyle.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          if (_showAddressModal)
            AddressFormModal(
              editAddress: _editingAddress,
              onSave: (address) {
                // Handle save
                setState(() => _showAddressModal = false);
              },
              onClose: () => setState(() => _showAddressModal = false),
            ),
        ],
      ),
    );
  }
}
