import 'dart:async';
import 'package:flutter/material.dart' hide BoxShadow, BoxDecoration;
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';
import 'package:orderease/theme/app_theme.dart';
import 'package:orderease/utils/sample_data.dart';
import 'package:orderease/widgets/navigation/bottom_navbar.dart';
import 'package:orderease/widgets/navigation/transparent_app_bar.dart';
import 'package:orderease/widgets/orders/order_status_stepper.dart';
import 'package:orderease/utils/order_history_data.dart'; // For OrderStatus enum

class OrderTrackingScreen extends StatefulWidget {
  const OrderTrackingScreen({super.key});

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  OrderStatus _currentStatus = OrderStatus.received;
  Timer? _timer;

  // Sample order data matching the React snippet
  final String _orderNumber = 'ORD-12345';
  late final List<Map<String, dynamic>> _orderItems;

  final Map<OrderStatus, String> _estimatedTimes = {
    OrderStatus.received: '15-20 mins',
    OrderStatus.preparing: '10-15 mins',
    OrderStatus.ready: 'Ready now!',
    OrderStatus.completed: 'Completed',
  };

  @override
  void initState() {
    super.initState();
    _orderItems = [
      {
        'item': menuItems[0], // Caramel Macchiato
        'quantity': 2,
      },
      {
        'item': menuItems[4], // Avocado Toast
        'quantity': 1,
      },
    ];
    _startStatusProgression();
  }

  void _startStatusProgression() {
    // Status progression: received -> preparing -> ready -> completed
    // Timings: 3s, 5s, 4s

    // We start at received.
    // After 3s -> preparing
    _timer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() => _currentStatus = OrderStatus.preparing);

        // After 5s -> ready
        _timer = Timer(const Duration(seconds: 5), () {
          if (mounted) {
            setState(() => _currentStatus = OrderStatus.ready);

            // After 4s -> completed
            _timer = Timer(const Duration(seconds: 4), () {
              if (mounted) {
                setState(() => _currentStatus = OrderStatus.completed);
              }
            });
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLightest,
      appBar: const TransparentAppBar(
        title: 'Order Tracking',
        showBackButton: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Order Number
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 500),
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Transform.translate(
                    offset: Offset(0, -10 * (1 - value)),
                    child: child,
                  ),
                );
              },
              child: Column(
                children: [
                  Text(
                    'Order Number',
                    style: AppTheme.textStyle.copyWith(
                      fontSize: 14,
                      color: Colors.grey[500],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _orderNumber,
                    style: AppTheme.textStyle.copyWith(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Main Status Stepper Card
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeOut,
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Transform.translate(
                    offset: Offset(0, 20 * (1 - value)),
                    child: child,
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: AppTheme.neumorphicDecoration(borderRadius: 24),
                child: Column(
                  children: [
                    OrderStatusStepper(currentStatus: _currentStatus),

                    const SizedBox(height: 24),
                    const Divider(),
                    const SizedBox(height: 24),

                    // Estimated Time / Status Message
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: Column(
                        key: ValueKey(_currentStatus),
                        children: [
                          Text(
                            _currentStatus == OrderStatus.completed
                                ? 'Thank you for your order!'
                                : _currentStatus == OrderStatus.ready
                                ? 'Your order is ready for pickup'
                                : 'Estimated time',
                            style: AppTheme.textStyle.copyWith(
                              fontSize: 14,
                              color: Colors.grey[500],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _estimatedTimes[_currentStatus]!,
                            style: AppTheme.textStyle.copyWith(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Your Items Header
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Your Items',
                style: AppTheme.textStyle.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[500],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Order Items List
            Container(
              decoration: AppTheme.neumorphicDecoration(borderRadius: 24),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: _orderItems.asMap().entries.map((entry) {
                  final index = entry.key;
                  final itemData = entry.value;
                  final item = itemData['item'] as MenuItem;
                  final quantity = itemData['quantity'] as int;
                  final isLast = index == _orderItems.length - 1;

                  return TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: 1.0),
                    duration: Duration(milliseconds: 500 + (index * 100)),
                    curve: Curves.easeOut,
                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value,
                        child: Transform.translate(
                          offset: Offset(-20 * (1 - value), 0),
                          child: child,
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        boxShadow: const <BoxShadow>[],
                        border: isLast
                            ? null
                            : Border(
                                bottom: BorderSide(
                                  color: Colors.grey.withValues(alpha: 0.1),
                                ),
                              ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              image: DecorationImage(
                                image:
                                    (item.image.startsWith('assets/')
                                            ? AssetImage(item.image)
                                            : NetworkImage(item.image))
                                        as ImageProvider,
                                fit: BoxFit.cover,
                              ),
                              boxShadow: const <BoxShadow>[
                                BoxShadow(
                                  color: AppTheme.shadowDark,
                                  offset: Offset(4, 4),
                                  blurRadius: 8,
                                ),
                                BoxShadow(
                                  color: AppTheme.shadowLight,
                                  offset: Offset(-4, -4),
                                  blurRadius: 8,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.name,
                                  style: AppTheme.textStyle.copyWith(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Text(
                                      'Qty: $quantity',
                                      style: AppTheme.textStyle.copyWith(
                                        fontSize: 14,
                                        color: Colors.grey[500],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                      ),
                                      child: Text(
                                        '•',
                                        style: TextStyle(
                                          color: Colors.grey[300],
                                        ),
                                      ),
                                    ),
                                    Text(
                                      '₱${(item.price * quantity).toStringAsFixed(2)}',
                                      style: AppTheme.textStyle.copyWith(
                                        fontSize: 14,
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
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNavbar(),
    );
  }
}
