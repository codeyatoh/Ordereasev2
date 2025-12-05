import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:orderease/providers/cart_provider.dart';
import 'package:orderease/theme/app_theme.dart';
import 'package:orderease/widgets/cart/quantity_selector.dart';

class CartItemCard extends StatelessWidget {
  final CartItem item;
  final Function(String, int) onUpdateQuantity;
  final Function(String) onRemove;

  const CartItemCard({
    super.key,
    required this.item,
    required this.onUpdateQuantity,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(item.item.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onRemove(item.item.id),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: Colors.red[100],
        child: const Icon(LucideIcons.trash, color: Colors.red),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppTheme.backgroundDarker)),
        ),
        child: Row(
          children: [
            Container(
              decoration: AppTheme.neumorphicDecoration(borderRadius: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: item.item.image.startsWith('assets/')
                    ? Image.asset(
                        item.item.image,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      )
                    : CachedNetworkImage(
                        imageUrl: item.item.image,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        item.item.name,
                        style: AppTheme.textStyle.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => onRemove(item.item.id),
                        child: Icon(
                          LucideIcons.x,
                          size: 20,
                          color: AppTheme.primary.withValues(alpha: 0.6),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '₱${item.item.price.toStringAsFixed(2)}',
                    style: AppTheme.textStyle.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      QuantitySelector(
                        quantity: item.quantity,
                        onIncrease: () =>
                            onUpdateQuantity(item.item.id, item.quantity + 1),
                        onDecrease: () =>
                            onUpdateQuantity(item.item.id, item.quantity - 1),
                      ),
                      Text(
                        '₱${(item.item.price * item.quantity).toStringAsFixed(2)}',
                        style: AppTheme.textStyle.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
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
    );
  }
}
