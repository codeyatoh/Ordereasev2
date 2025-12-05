import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:orderease/theme/app_theme.dart';
import 'package:orderease/utils/sample_data.dart';
import 'package:orderease/widgets/cart/quantity_selector.dart';
import 'package:orderease/widgets/common/primary_button.dart';
import 'package:orderease/widgets/navigation/transparent_app_bar.dart';
import 'package:provider/provider.dart';
import 'package:orderease/providers/cart_provider.dart';
import 'package:orderease/providers/favorites_provider.dart';

class ItemDetailsScreen extends StatefulWidget {
  final String itemId;

  const ItemDetailsScreen({super.key, required this.itemId});

  @override
  State<ItemDetailsScreen> createState() => _ItemDetailsScreenState();
}

class _ItemDetailsScreenState extends State<ItemDetailsScreen> {
  late MenuItem _item;
  int _quantity = 1;

  @override
  void initState() {
    super.initState();
    _item = menuItems.firstWhere(
      (item) => item.id == widget.itemId,
      orElse: () => menuItems[0],
    );
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final favoritesProvider = Provider.of<FavoritesProvider>(context);

    return Scaffold(
      backgroundColor: AppTheme.backgroundLightest,
      body: Stack(
        children: [
          // Background Image
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.of(context).size.height * 0.45,
            child: _item.image.startsWith('assets/')
                ? Image.asset(_item.image, fit: BoxFit.cover)
                : CachedNetworkImage(imageUrl: _item.image, fit: BoxFit.cover),
          ),
          // App Bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: TransparentAppBar(
              title: '',
              showBackButton: true,
              cartItemCount: cartProvider.getCartCount(),
            ),
          ),
          // Content
          Positioned(
            top: MediaQuery.of(context).size.height * 0.4,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: AppTheme.neumorphicDecoration(
                          borderRadius: 20,
                        ),
                        child: Text(
                          _item.category,
                          style: AppTheme.textStyle.copyWith(
                            color: AppTheme.primary,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          favoritesProvider.toggleFavorite(_item.id);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: AppTheme.neumorphicDecoration(
                            borderRadius: 50,
                          ),
                          child: Icon(
                            favoritesProvider.isFavorite(_item.id)
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: favoritesProvider.isFavorite(_item.id)
                                ? Colors.red
                                : AppTheme.primary.withValues(alpha: 0.6),
                            size: 24,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _item.name,
                    style: AppTheme.textStyle.copyWith(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '₱${_item.price.toStringAsFixed(2)}',
                    style: AppTheme.textStyle.copyWith(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Description',
                    style: AppTheme.textStyle.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _item.description,
                    style: AppTheme.textStyle.copyWith(
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      QuantitySelector(
                        quantity: _quantity,
                        onIncrease: () => setState(() => _quantity++),
                        onDecrease: () {
                          if (_quantity > 1) setState(() => _quantity--);
                        },
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        child: PrimaryButton(
                          text: 'Add to Cart',
                          icon: const Icon(
                            LucideIcons.shopping_bag,
                            color: AppTheme.primary,
                            size: 20,
                          ),
                          onClick: () {
                            cartProvider.addToCart(_item, _quantity);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${_item.name} added to cart'),
                                duration: const Duration(seconds: 1),
                              ),
                            );
                            context.pop();
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
