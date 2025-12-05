import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:orderease/providers/cart_provider.dart';
import 'package:orderease/providers/checkout_provider.dart';
import 'package:orderease/theme/app_theme.dart';
import 'package:orderease/widgets/addresses/address_form_modal.dart';
import 'package:orderease/widgets/checkout/contact_information_section.dart';
import 'package:orderease/widgets/checkout/delivery_method_selector.dart';
import 'package:orderease/widgets/checkout/payment_method_selector.dart';
import 'package:orderease/widgets/checkout/pickup_location_selector.dart';
import 'package:orderease/widgets/checkout/saved_address_selector.dart';
import 'package:orderease/widgets/common/primary_button.dart';
import 'package:orderease/widgets/navigation/transparent_app_bar.dart';
import 'package:provider/provider.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _deliveryMethod = 'delivery';
  String _selectedPickupLocationId = '1';
  String _selectedAddressId = '1';
  bool _isProcessing = false;
  bool _showAddressModal = false;

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final totals = cartProvider.getCartTotal();

    // Adjust service fee based on delivery method
    double serviceFee = _deliveryMethod == 'delivery' ? 50.0 : 25.0;
    double finalTotal = totals['subtotal']! + totals['tax']! + serviceFee;

    void handlePlaceOrder() {
      final checkoutProvider = Provider.of<CheckoutProvider>(
        context,
        listen: false,
      );

      // Validate contact information
      if (!checkoutProvider.isContactInfoValid) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please enter your contact information'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // Validate payment method
      if (!checkoutProvider.isPaymentMethodValid) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select a payment method'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      setState(() => _isProcessing = true);

      // Simulate API call
      Future.delayed(const Duration(seconds: 2), () {
        if (!context.mounted) return;

        setState(() => _isProcessing = false);
        cartProvider.clearCart();
        checkoutProvider.clearCheckout();

        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            backgroundColor: AppTheme.backgroundLightest,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text(
              'Order Placed!',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            content: const Text('Your order has been successfully placed.'),
            actions: [
              TextButton(
                onPressed: () {
                  context.pop(); // Close dialog
                  context.go('/orders'); // Go to orders
                },
                child: const Text(
                  'View Orders',
                  style: TextStyle(color: AppTheme.primary),
                ),
              ),
            ],
          ),
        );
      });
    }

    return Scaffold(
      backgroundColor: AppTheme.backgroundLightest,
      appBar: const TransparentAppBar(title: 'Checkout', showBackButton: true),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DeliveryMethodSelector(
                        selectedMethod: _deliveryMethod,
                        onSelect: (method) =>
                            setState(() => _deliveryMethod = method),
                      ),
                      const SizedBox(height: 24),
                      if (_deliveryMethod == 'pickup')
                        PickupLocationSelector(
                          selectedLocationId: _selectedPickupLocationId,
                          onSelect: (id) =>
                              setState(() => _selectedPickupLocationId = id),
                        )
                      else
                        SavedAddressSelector(
                          selectedAddressId: _selectedAddressId,
                          onSelect: (id) =>
                              setState(() => _selectedAddressId = id),
                        ),
                      const SizedBox(height: 24),
                      const ContactInformationSection(),
                      const SizedBox(height: 24),
                      const PaymentMethodSelector(),
                      const SizedBox(height: 24),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: AppTheme.neumorphicDecoration(
                          borderRadius: 24,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Order Summary',
                              style: AppTheme.textStyle.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Subtotal',
                                  style: AppTheme.textStyle.copyWith(
                                    color: Colors.grey[600],
                                  ),
                                ),
                                Text(
                                  '₱${totals['subtotal']!.toStringAsFixed(2)}',
                                  style: AppTheme.textStyle.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'VAT (12%)',
                                  style: AppTheme.textStyle.copyWith(
                                    color: Colors.grey[600],
                                  ),
                                ),
                                Text(
                                  '₱${totals['tax']!.toStringAsFixed(2)}',
                                  style: AppTheme.textStyle.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  _deliveryMethod == 'delivery'
                                      ? 'Delivery Fee'
                                      : 'Service Fee',
                                  style: AppTheme.textStyle.copyWith(
                                    color: Colors.grey[600],
                                  ),
                                ),
                                Text(
                                  '₱${serviceFee.toStringAsFixed(2)}',
                                  style: AppTheme.textStyle.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              child: Divider(),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total',
                                  style: AppTheme.textStyle.copyWith(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  '₱${finalTotal.toStringAsFixed(2)}',
                                  style: AppTheme.textStyle.copyWith(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.primary,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  color: AppTheme.backgroundLightest,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 20,
                      offset: Offset(0, -5),
                    ),
                  ],
                ),
                child: PrimaryButton(
                  text: 'Place Order',
                  onClick: handlePlaceOrder,
                  isLoading: _isProcessing,
                ),
              ),
            ],
          ),
          if (_showAddressModal)
            AddressFormModal(
              onSave: (address) {
                // Handle save address
                setState(() => _showAddressModal = false);
              },
              onClose: () => setState(() => _showAddressModal = false),
            ),
        ],
      ),
    );
  }
}
