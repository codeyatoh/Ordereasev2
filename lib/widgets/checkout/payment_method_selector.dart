import 'package:flutter/material.dart';
import 'package:orderease/providers/checkout_provider.dart';
import 'package:orderease/theme/app_theme.dart';
import 'package:orderease/utils/payment_method.dart';
import 'package:provider/provider.dart';

class PaymentMethodSelector extends StatefulWidget {
  const PaymentMethodSelector({super.key});

  @override
  State<PaymentMethodSelector> createState() => _PaymentMethodSelectorState();
}

class _PaymentMethodSelectorState extends State<PaymentMethodSelector> {
  PaymentMethodType? _selectedType;
  EWalletProvider? _selectedEWallet;

  @override
  Widget build(BuildContext context) {
    final checkoutProvider = Provider.of<CheckoutProvider>(context);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppTheme.neumorphicDecoration(borderRadius: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.payment_outlined,
                  color: AppTheme.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Payment Method',
                style: AppTheme.textStyle.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildPaymentOption(
            type: PaymentMethodType.cashOnPickup,
            label: 'Cash on Pickup',
            icon: Icons.money_outlined,
            checkoutProvider: checkoutProvider,
          ),
          const SizedBox(height: 12),
          _buildPaymentOption(
            type: PaymentMethodType.creditDebitCard,
            label: 'Credit/Debit Card',
            icon: Icons.credit_card_outlined,
            checkoutProvider: checkoutProvider,
          ),
          const SizedBox(height: 12),
          _buildPaymentOption(
            type: PaymentMethodType.eWallet,
            label: 'E-Wallet',
            icon: Icons.account_balance_wallet_outlined,
            checkoutProvider: checkoutProvider,
            hasExpansion: true,
          ),
          // E-Wallet sub-options
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: _selectedType == PaymentMethodType.eWallet
                ? Container(
                    margin: const EdgeInsets.only(left: 16, top: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.backgroundLightest,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey[300]!, width: 1),
                    ),
                    child: Column(
                      children: [
                        _buildEWalletOption(
                          provider: EWalletProvider.gcash,
                          label: 'GCash',
                          imagePath: 'assets/images/gcash_logo.png',
                          checkoutProvider: checkoutProvider,
                        ),
                        const SizedBox(height: 12),
                        _buildEWalletOption(
                          provider: EWalletProvider.maya,
                          label: 'Maya',
                          imagePath: 'assets/images/maya_logo.png',
                          checkoutProvider: checkoutProvider,
                        ),
                      ],
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentOption({
    required PaymentMethodType type,
    required String label,
    required IconData icon,
    required CheckoutProvider checkoutProvider,
    bool hasExpansion = false,
  }) {
    final isSelected = _selectedType == type;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedType = type;
          if (type != PaymentMethodType.eWallet) {
            _selectedEWallet = null;
            checkoutProvider.updatePaymentMethod(type);
          } else {
            // Don't update provider until e-wallet is selected
            checkoutProvider.updatePaymentMethod(
              type,
              eWalletProvider: _selectedEWallet,
            );
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.backgroundLightest,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppTheme.primary : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppTheme.primary : Colors.grey[400]!,
                  width: 2,
                ),
                color: AppTheme.backgroundLightest,
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppTheme.primary,
                        ),
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Icon(
              icon,
              color: isSelected ? AppTheme.primary : Colors.grey[600],
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: AppTheme.textStyle.copyWith(
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: isSelected ? AppTheme.primary : Colors.grey[800],
                  fontSize: 14,
                ),
              ),
            ),
            if (hasExpansion)
              Icon(
                _selectedType == PaymentMethodType.eWallet
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down,
                color: isSelected ? AppTheme.primary : Colors.grey[400],
                size: 20,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildEWalletOption({
    required EWalletProvider provider,
    required String label,
    required String imagePath,
    required CheckoutProvider checkoutProvider,
  }) {
    final isSelected = _selectedEWallet == provider;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedEWallet = provider;
          checkoutProvider.updatePaymentMethod(
            PaymentMethodType.eWallet,
            eWalletProvider: provider,
          );
        });
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppTheme.backgroundLightest,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppTheme.primary : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppTheme.primary : Colors.grey[400]!,
                  width: 2,
                ),
                color: AppTheme.backgroundLightest,
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppTheme.primary,
                        ),
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            // Logo placeholder - you can replace with actual images
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: provider == EWalletProvider.gcash
                    ? Colors.blue[700]
                    : Colors.green[700],
                borderRadius: BorderRadius.circular(4),
              ),
              child: Center(
                child: Text(
                  provider == EWalletProvider.gcash ? 'G' : 'M',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: AppTheme.textStyle.copyWith(
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected ? AppTheme.primary : Colors.grey[800],
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
