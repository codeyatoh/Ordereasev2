import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:orderease/theme/app_theme.dart';
import 'package:orderease/utils/sample_data.dart';
import 'package:orderease/widgets/common/search_bar.dart' as custom;
import 'package:orderease/widgets/menu/category_chips.dart';
import 'package:orderease/widgets/menu/menu_item_card.dart';
import 'package:orderease/widgets/navigation/bottom_navbar.dart';
import 'package:orderease/widgets/navigation/transparent_app_bar.dart';
import 'package:provider/provider.dart';
import 'package:orderease/providers/cart_provider.dart';
import 'package:orderease/providers/favorites_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = 'All';
  String _searchQuery = '';

  List<MenuItem> get _filteredItems {
    return menuItems.where((item) {
      final matchesCategory =
          _selectedCategory == 'All' || item.category == _selectedCategory;
      final matchesSearch =
          item.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          item.description.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 600;

    // Calculate dynamic aspect ratio based on screen width
    // Base calculation on a reference width (e.g., 375 for mobile)
    final double cardWidth =
        (size.width - 48) / 2; // (Screen width - padding - spacing) / 2
    final double cardHeight =
        cardWidth * 1.6; // Increased height multiplier to prevent overflow
    final double childAspectRatio = cardWidth / cardHeight;

    return Scaffold(
      backgroundColor: AppTheme.backgroundLightest,
      appBar: TransparentAppBar(
        title: 'OrderEase',
        useScriptFont: true,
        cartItemCount: cartProvider.getCartCount(),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Text removed as per user request
                const SizedBox(height: 24),
                custom.SearchBar(
                  onSearch: (query) => setState(() => _searchQuery = query),
                ),
              ],
            ),
          ),
          CategoryChips(
            categories: categories,
            onSelect: (category) =>
                setState(() => _selectedCategory = category),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_selectedCategory == 'All' && _searchQuery.isEmpty) ...[
                    Text(
                      'Popular Now',
                      style: AppTheme.textStyle.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 300, // Increased height to prevent overflow
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: popularItems.length,
                        itemBuilder: (context, index) {
                          final item = popularItems[index];
                          return Container(
                            width:
                                size.width *
                                0.5, // Dynamic width (50% of screen)
                            constraints: const BoxConstraints(
                              minWidth: 160,
                              maxWidth: 240,
                            ),
                            margin: const EdgeInsets.only(
                              right: 16,
                              bottom: 16,
                            ),
                            child: MenuItemCard(
                              item: item.copyWith(
                                isFavorite: favoritesProvider.isFavorite(
                                  item.id,
                                ),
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
                              onClick: (item) =>
                                  context.push('/item/${item.id}'),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                  Text(
                    _selectedCategory == 'All'
                        ? 'All Menu'
                        : '$_selectedCategory Menu',
                    style: AppTheme.textStyle.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: isSmallScreen
                          ? 2
                          : 3, // Responsive column count
                      childAspectRatio: childAspectRatio,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: _filteredItems.length,
                    itemBuilder: (context, index) {
                      final item = _filteredItems[index];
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
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const BottomNavbar(),
    );
  }
}
