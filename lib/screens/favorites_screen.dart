import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:orderease/theme/app_theme.dart';
import 'package:orderease/widgets/menu/menu_item_card.dart';
import 'package:orderease/widgets/navigation/transparent_app_bar.dart';
import 'package:provider/provider.dart';
import 'package:orderease/providers/cart_provider.dart';
import 'package:orderease/providers/favorites_provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final favoriteItems = favoritesProvider.getFavoriteItems();

    return Scaffold(
      backgroundColor: AppTheme.backgroundLightest,
      appBar: const TransparentAppBar(title: 'Favorites', showBackButton: true),
      body: favoriteItems.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: AppTheme.neumorphicDecoration(borderRadius: 50),
                    child: Icon(
                      LucideIcons.heart,
                      size: 48,
                      color: AppTheme.primary.withValues(alpha: 0.4),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'No favorites yet',
                    style: AppTheme.textStyle.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Start adding items you love!',
                    style: AppTheme.textStyle.copyWith(color: Colors.grey[500]),
                  ),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.65,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: favoriteItems.length,
              itemBuilder: (context, index) {
                final item = favoriteItems[index];
                return MenuItemCard(
                  item: item.copyWith(
                    isFavorite: favoritesProvider.isFavorite(item.id),
                  ),
                  onAddToCart: (item) {
                    cartProvider.addToCart(item);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${item.name} added to cart'),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                  onToggleFavorite: (id) {
                    favoritesProvider.toggleFavorite(id);
                  },
                  onClick: (item) => context.push('/item/${item.id}'),
                );
              },
            ),
    );
  }
}
