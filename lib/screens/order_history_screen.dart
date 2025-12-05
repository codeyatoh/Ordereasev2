import 'package:flutter/material.dart' hide BoxShadow, BoxDecoration;
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:go_router/go_router.dart';
import 'package:orderease/theme/app_theme.dart';
import 'package:orderease/utils/order_history_data.dart';
import 'package:orderease/widgets/navigation/transparent_app_bar.dart';

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  String? _expandedOrderId;

  void _toggleExpand(String orderId) {
    setState(() {
      _expandedOrderId = _expandedOrderId == orderId ? null : orderId;
    });
  }

  void _handleReorder(Order order) {
    // In a real app, this would add items to cart
    context.push('/cart');
  }

  @override
  Widget build(BuildContext context) {
    if (orderHistory.isEmpty) {
      return Scaffold(
        backgroundColor: AppTheme.backgroundLightest,
        appBar: const TransparentAppBar(
          title: 'Order History',
          showBackButton: true,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: const BoxDecoration(
                    color: AppTheme.backgroundLightest,
                    shape: BoxShape.circle,
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: AppTheme.shadowDark,
                        offset: Offset(8, 8),
                        blurRadius: 16,
                        inset: true,
                      ),
                      BoxShadow(
                        color: AppTheme.shadowLight,
                        offset: Offset(-8, -8),
                        blurRadius: 16,
                        inset: true,
                      ),
                    ],
                  ),
                  child: Icon(
                    LucideIcons.clock,
                    size: 48,
                    color: Colors.grey[400],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'No Orders Yet',
                  style: AppTheme.textStyle.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Your order history will appear here once you place your first order',
                  textAlign: TextAlign.center,
                  style: AppTheme.textStyle.copyWith(color: Colors.grey[600]),
                ),
                const SizedBox(height: 24),
                GestureDetector(
                  onTap: () => context.go('/home'),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                    decoration: AppTheme.neumorphicDecoration(
                      borderRadius: 16,
                    ).copyWith(color: AppTheme.primary),
                    child: Text(
                      'Start Ordering',
                      style: AppTheme.textStyle.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppTheme.backgroundLightest,
      appBar: const TransparentAppBar(
        title: 'Order History',
        showBackButton: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: orderHistory.length,
        itemBuilder: (context, index) {
          final order = orderHistory[index];
          final isExpanded = _expandedOrderId == order.id;

          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.only(bottom: 16),
            decoration: AppTheme.neumorphicDecoration(borderRadius: 24),
            child: Column(
              children: [
                // Header
                GestureDetector(
                  onTap: () => _toggleExpand(order.id),
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        LucideIcons.receipt,
                                        size: 16,
                                        color: AppTheme.primary,
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        order.orderNumber,
                                        style: AppTheme.textStyle.copyWith(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    formatOrderDate(order.date),
                                    style: AppTheme.textStyle.copyWith(
                                      fontSize: 12,
                                      color: Colors.grey[500],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: order.status == OrderStatus.completed
                                        ? Colors.transparent
                                        : Colors.black.withValues(alpha: 0.05),
                                    borderRadius: BorderRadius.circular(20),
                                    boxShadow:
                                        order.status == OrderStatus.completed
                                        ? const <BoxShadow>[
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
                                          ]
                                        : const <BoxShadow>[],
                                  ),
                                  child: Text(
                                    getStatusLabel(order.status),
                                    style: AppTheme.textStyle.copyWith(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color:
                                          order.status == OrderStatus.completed
                                          ? AppTheme.primary
                                          : Colors.grey[500],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                AnimatedRotation(
                                  turns: isExpanded ? 0.5 : 0,
                                  duration: const Duration(milliseconds: 300),
                                  child: Icon(
                                    LucideIcons.chevron_down,
                                    size: 20,
                                    color: Colors.grey[400],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  order.deliveryMethod == 'pickup'
                                      ? LucideIcons.package
                                      : LucideIcons.truck,
                                  size: 16,
                                  color: Colors.grey[600],
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  order.deliveryMethod == 'pickup'
                                      ? 'Pickup'
                                      : 'Delivery',
                                  style: AppTheme.textStyle.copyWith(
                                    fontSize: 14,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              '₱${order.total.toStringAsFixed(2)}',
                              style: AppTheme.textStyle.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // Expanded Details
                AnimatedSize(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  child: isExpanded
                      ? Container(
                          decoration: const BoxDecoration(
                            boxShadow: <BoxShadow>[],
                            border: Border(
                              top: BorderSide(
                                color: Color(
                                  0x1A6F4E37,
                                ), // AppTheme.primary.withValues(alpha: 0.1) is not const?
                                // AppTheme.primary is const Color(0xFF6F4E37).
                                // .withValues(...) is NOT const.
                                // So I cannot make this const!
                                // Wait, if I cannot make it const, then `const <BoxShadow>[]` IS correct.
                                // So why did analyze complain?
                              ),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Items
                                Text(
                                  'Items',
                                  style: AppTheme.textStyle.copyWith(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                ...order.items.map(
                                  (orderItem) => Padding(
                                    padding: const EdgeInsets.only(bottom: 8.0),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 48,
                                          height: 48,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            image: DecorationImage(
                                              image:
                                                  (orderItem.item.image
                                                              .startsWith(
                                                                'assets/',
                                                              )
                                                          ? AssetImage(
                                                              orderItem
                                                                  .item
                                                                  .image,
                                                            )
                                                          : NetworkImage(
                                                              orderItem
                                                                  .item
                                                                  .image,
                                                            ))
                                                      as ImageProvider,
                                              fit: BoxFit.cover,
                                            ),
                                            boxShadow: const <BoxShadow>[
                                              BoxShadow(
                                                color: AppTheme.shadowDark,
                                                offset: Offset(2, 2),
                                                blurRadius: 4,
                                              ),
                                              BoxShadow(
                                                color: AppTheme.shadowLight,
                                                offset: Offset(-2, -2),
                                                blurRadius: 4,
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                orderItem.item.name,
                                                style: AppTheme.textStyle
                                                    .copyWith(
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                              ),
                                              Text(
                                                'Qty: ${orderItem.quantity}',
                                                style: AppTheme.textStyle
                                                    .copyWith(
                                                      fontSize: 12,
                                                      color: Colors.grey[500],
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Text(
                                          '₱${(orderItem.item.price * orderItem.quantity).toStringAsFixed(2)}',
                                          style: AppTheme.textStyle.copyWith(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),

                                // Location/Address
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(
                                      LucideIcons.map_pin,
                                      size: 16,
                                      color: AppTheme.primary,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            order.deliveryMethod == 'pickup'
                                                ? 'Pickup Location'
                                                : 'Delivery Address',
                                            style: AppTheme.textStyle.copyWith(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                            ),
                                          ),
                                          Text(
                                            order.deliveryMethod == 'pickup'
                                                ? order.location
                                                : order.address ?? '',
                                            style: AppTheme.textStyle.copyWith(
                                              fontSize: 12,
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),

                                // Summary
                                Container(
                                  padding: const EdgeInsets.only(top: 12),
                                  decoration: const BoxDecoration(
                                    boxShadow: <BoxShadow>[],
                                    border: Border(
                                      top: BorderSide(color: Color(0x1A6F4E37)),
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      _buildSummaryRow(
                                        'Subtotal',
                                        order.subtotal,
                                      ),
                                      _buildSummaryRow('VAT (12%)', order.tax),
                                      _buildSummaryRow(
                                        order.deliveryMethod == 'pickup'
                                            ? 'Service Fee'
                                            : 'Delivery Fee',
                                        order.serviceFee,
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Total',
                                            style: AppTheme.textStyle.copyWith(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                            ),
                                          ),
                                          Text(
                                            '₱${order.total.toStringAsFixed(2)}',
                                            style: AppTheme.textStyle.copyWith(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                              color: AppTheme.primary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),

                                // Reorder Button
                                if (order.status == OrderStatus.completed) ...[
                                  const SizedBox(height: 16),
                                  GestureDetector(
                                    onTap: () => _handleReorder(order),
                                    child: Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 12,
                                      ),
                                      decoration:
                                          AppTheme.neumorphicDecoration(
                                            borderRadius: 16,
                                          ).copyWith(
                                            color: AppTheme.backgroundLightest,
                                          ),
                                      child: Center(
                                        child: Text(
                                          'Reorder',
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
                              ],
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSummaryRow(String label, double amount) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTheme.textStyle.copyWith(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          Text(
            '₱${amount.toStringAsFixed(2)}',
            style: AppTheme.textStyle.copyWith(fontSize: 14),
          ),
        ],
      ),
    );
  }
}
