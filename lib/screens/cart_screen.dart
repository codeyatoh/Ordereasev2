import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:orderease/providers/cart_provider.dart';
import 'package:orderease/theme/app_theme.dart';
import 'package:orderease/widgets/cart/cart_item_card.dart';
import 'package:orderease/widgets/common/primary_button.dart';
import 'package:orderease/widgets/navigation/transparent_app_bar.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final cartItems = cartProvider.cartItems;
    final totals = cartProvider.getCartTotal();

    return Scaffold(
      backgroundColor: AppTheme.backgroundLightest,
      appBar: const TransparentAppBar(title: 'My Cart', showBackButton: true),
      body: cartItems.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: AppTheme.neumorphicDecoration(borderRadius: 50),
                    child: Icon(
                      LucideIcons.shopping_bag,
                      size: 48,
                      color: AppTheme.primary.withValues(alpha: 0.4),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Your cart is empty',
                    style: AppTheme.textStyle.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Looks like you haven\'t added anything yet.',
                    style: AppTheme.textStyle.copyWith(color: Colors.grey[500]),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: 200,
                    child: PrimaryButton(
                      text: 'Start Ordering',
                      onClick: () => context.go('/home'),
                    ),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartItems[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: CartItemCard(
                          item: item,
                          onUpdateQuantity: cartProvider.updateQuantity,
                          onRemove: cartProvider.removeFromCart,
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: const BoxDecoration(
                    color: AppTheme.backgroundLightest,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(32),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 20,
                        offset: Offset(0, -5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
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
                            '₱${totals['total']!.toStringAsFixed(2)}',
                            style: AppTheme.textStyle.copyWith(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      PrimaryButton(
                        text: 'Proceed to Checkout',
                        onClick: () => context.push('/checkout'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
