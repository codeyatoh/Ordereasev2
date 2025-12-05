import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:orderease/theme/app_theme.dart';
import 'package:orderease/utils/order_history_data.dart';
import 'package:orderease/widgets/navigation/transparent_app_bar.dart';
import 'package:orderease/widgets/orders/order_status_stepper.dart';

class OrderStatusScreen extends StatelessWidget {
  final String orderId;

  const OrderStatusScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    // In a real app, fetch order by ID. Using mock data for now.
    final order = orderHistory.firstWhere(
      (o) => o.id == orderId,
      orElse: () => orderHistory[0],
    );

    return Scaffold(
      backgroundColor: AppTheme.backgroundLightest,
      appBar: const TransparentAppBar(
        title: 'Order Status',
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: AppTheme.neumorphicDecoration(borderRadius: 24),
              child: Column(
                children: [
                  Text(
                    'Estimated Arrival',
                    style: AppTheme.textStyle.copyWith(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '15-20 Minutes',
                    style: AppTheme.textStyle.copyWith(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  OrderStatusStepper(currentStatus: order.status),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Order Details',
              style: AppTheme.textStyle.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: AppTheme.neumorphicDecoration(borderRadius: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Order Number',
                        style: AppTheme.textStyle.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
                      Text(
                        order.orderNumber,
                        style: AppTheme.textStyle.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Divider(),
                  ),
                  ...order.items.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${item.quantity}x ${item.item.name}',
                            style: AppTheme.textStyle,
                          ),
                          Text(
                            '₱${(item.item.price * item.quantity).toStringAsFixed(2)}',
                            style: AppTheme.textStyle.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Divider(),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total',
                        style: AppTheme.textStyle.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        '₱${order.total.toStringAsFixed(2)}',
                        style: AppTheme.textStyle.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: AppTheme.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            if (order.deliveryMethod == 'delivery') ...[
              Text(
                'Delivery Address',
                style: AppTheme.textStyle.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: AppTheme.neumorphicDecoration(borderRadius: 24),
                child: Row(
                  children: [
                    const Icon(LucideIcons.map_pin, color: AppTheme.primary),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        order.address ?? '',
                        style: AppTheme.textStyle,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
