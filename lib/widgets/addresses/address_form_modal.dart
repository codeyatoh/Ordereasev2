import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:orderease/theme/app_theme.dart';
import 'package:orderease/utils/address_data.dart';
import 'package:orderease/widgets/common/primary_button.dart';

class AddressFormModal extends StatefulWidget {
  final SavedAddress? editAddress;
  final Function(SavedAddress) onSave;
  final VoidCallback onClose;

  const AddressFormModal({
    super.key,
    this.editAddress,
    required this.onSave,
    required this.onClose,
  });

  @override
  State<AddressFormModal> createState() => _AddressFormModalState();
}

class _AddressFormModalState extends State<AddressFormModal> {
  late String _label;
  late String _customLabel;
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _streetController;
  late TextEditingController _barangayController;
  late TextEditingController _cityController;
  late TextEditingController _provinceController;
  late TextEditingController _postalCodeController;
  late bool _isDefault;

  @override
  void initState() {
    super.initState();
    final addr = widget.editAddress;
    _label = addr?.label ?? 'Home';
    _customLabel = '';
    _nameController = TextEditingController(text: addr?.name ?? '');
    _phoneController = TextEditingController(text: addr?.phone ?? '');
    _streetController = TextEditingController(text: addr?.street ?? '');
    _barangayController = TextEditingController(text: addr?.barangay ?? '');
    _cityController = TextEditingController(text: addr?.city ?? '');
    _provinceController = TextEditingController(text: addr?.province ?? '');
    _postalCodeController = TextEditingController(text: addr?.postalCode ?? '');
    _isDefault = addr?.isDefault ?? false;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _streetController.dispose();
    _barangayController.dispose();
    _cityController.dispose();
    _provinceController.dispose();
    _postalCodeController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    final finalLabel = _label == 'Other' ? _customLabel : _label;
    final newAddress = SavedAddress(
      id: widget.editAddress?.id ?? DateTime.now().toString(),
      label: finalLabel,
      name: _nameController.text,
      phone: _phoneController.text,
      street: _streetController.text,
      barangay: _barangayController.text,
      city: _cityController.text,
      province: _provinceController.text,
      postalCode: _postalCodeController.text.isNotEmpty
          ? _postalCodeController.text
          : null,
      isDefault: _isDefault,
    );
    widget.onSave(newAddress);
    widget.onClose();
  }

  bool get _isValid {
    return (_label != 'Other' || _customLabel.trim().isNotEmpty) &&
        _nameController.text.trim().isNotEmpty &&
        _phoneController.text.trim().isNotEmpty &&
        _streetController.text.trim().isNotEmpty &&
        _barangayController.text.trim().isNotEmpty &&
        _cityController.text.trim().isNotEmpty &&
        _provinceController.text.trim().isNotEmpty;
  }

  Widget _buildLabelOption(String option, IconData icon) {
    final isSelected = _label == option;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _label = option),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(12),
          decoration: AppTheme.neumorphicDecoration(
            isPressed: isSelected,
            borderRadius: 16,
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: isSelected ? AppTheme.primary : Colors.grey,
                size: 20,
              ),
              const SizedBox(height: 4),
              Text(
                option,
                style: AppTheme.textStyle.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? AppTheme.primary : Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInput(
    String label,
    TextEditingController controller, {
    String? placeholder,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTheme.textStyle.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: AppTheme.neumorphicInputDecoration(borderRadius: 16),
          child: TextField(
            controller: controller,
            style: AppTheme.textStyle.copyWith(fontSize: 14),
            decoration: InputDecoration(
              hintText: placeholder,
              hintStyle: AppTheme.textStyle.copyWith(
                color: Colors.grey,
                fontSize: 14,
              ),
              border: InputBorder.none,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onTap: widget.onClose,
          child: Container(color: Colors.black.withValues(alpha: 0.2)),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.9,
            ),
            decoration: const BoxDecoration(
              color: AppTheme.backgroundLightest,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 20,
                  offset: Offset(0, -5),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.editAddress != null
                            ? 'Edit Address'
                            : 'Add New Address',
                        style: AppTheme.textStyle.copyWith(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      GestureDetector(
                        onTap: widget.onClose,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: AppTheme.neumorphicDecoration(
                            borderRadius: 50,
                          ),
                          child: const Icon(
                            LucideIcons.x,
                            size: 20,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                // Form
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Label',
                          style: AppTheme.textStyle.copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            _buildLabelOption('Home', LucideIcons.house),
                            const SizedBox(width: 12),
                            _buildLabelOption('Office', LucideIcons.briefcase),
                            const SizedBox(width: 12),
                            _buildLabelOption('Other', LucideIcons.map_pin),
                          ],
                        ),
                        if (_label == 'Other') ...[
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 4,
                            ),
                            decoration: AppTheme.neumorphicInputDecoration(
                              borderRadius: 16,
                            ),
                            child: TextField(
                              onChanged: (val) =>
                                  setState(() => _customLabel = val),
                              style: AppTheme.textStyle.copyWith(fontSize: 14),
                              decoration: InputDecoration(
                                hintText: 'Enter custom label',
                                hintStyle: AppTheme.textStyle.copyWith(
                                  color: Colors.grey,
                                  fontSize: 14,
                                ),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 16),
                        _buildInput(
                          'Full Name',
                          _nameController,
                          placeholder: 'Enter recipient name',
                        ),
                        const SizedBox(height: 16),
                        _buildInput(
                          'Phone Number',
                          _phoneController,
                          placeholder: '+63 912 345 6789',
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Address Details',
                          style: AppTheme.textStyle.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Colors.grey[700],
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildInput(
                          'Street Address',
                          _streetController,
                          placeholder: 'House/Building No., Street Name',
                        ),
                        const SizedBox(height: 16),
                        _buildInput(
                          'Barangay',
                          _barangayController,
                          placeholder: 'Enter barangay',
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: _buildInput(
                                'City',
                                _cityController,
                                placeholder: 'City',
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildInput(
                                'Province',
                                _provinceController,
                                placeholder: 'Province',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _buildInput(
                          'Postal Code (Optional)',
                          _postalCodeController,
                          placeholder: 'e.g., 1203',
                        ),
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () =>
                                  setState(() => _isDefault = !_isDefault),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                width: 24,
                                height: 24,
                                decoration: AppTheme.neumorphicDecoration(
                                  isPressed: _isDefault,
                                  borderRadius: 6,
                                ),
                                child: _isDefault
                                    ? const Center(
                                        child: Icon(
                                          LucideIcons.check,
                                          size: 16,
                                          color: AppTheme.primary,
                                        ),
                                      )
                                    : null,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Set as default address',
                              style: AppTheme.textStyle.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        PrimaryButton(
                          text: widget.editAddress != null
                              ? 'Save Changes'
                              : 'Add Address',
                          onClick: _handleSubmit,
                          disabled: !_isValid,
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).viewInsets.bottom,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
