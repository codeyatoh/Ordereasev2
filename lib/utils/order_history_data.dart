import 'package:orderease/utils/sample_data.dart';

enum OrderStatus { received, preparing, ready, completed }

class OrderItem {
  final MenuItem item;
  final int quantity;

  OrderItem({required this.item, required this.quantity});
}

class Order {
  final String id;
  final String orderNumber;
  final DateTime date;
  final OrderStatus status;
  final List<OrderItem> items;
  final double subtotal;
  final double tax;
  final double serviceFee;
  final double total;
  final String deliveryMethod; // 'pickup' or 'delivery'
  final String location; // Pickup location name or Delivery address
  final String? address; // Full address if delivery
  final String? contactName; // Customer's full name
  final String? contactPhone; // Customer's phone number
  final String? paymentMethod; // Payment method used
  final String?
  eWalletProvider; // E-wallet provider (gcash, maya) if applicable

  Order({
    required this.id,
    required this.orderNumber,
    required this.date,
    required this.status,
    required this.items,
    required this.subtotal,
    required this.tax,
    required this.serviceFee,
    required this.total,
    required this.deliveryMethod,
    required this.location,
    this.address,
    this.contactName,
    this.contactPhone,
    this.paymentMethod,
    this.eWalletProvider,
  });
}

String formatOrderDate(DateTime date) {
  // Simple formatting, can use intl package for better formatting
  final months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  return '${months[date.month - 1]} ${date.day}, ${date.year} • ${date.hour > 12 ? date.hour - 12 : date.hour}:${date.minute.toString().padLeft(2, '0')} ${date.hour >= 12 ? 'PM' : 'AM'}';
}

String getStatusLabel(OrderStatus status) {
  switch (status) {
    case OrderStatus.received:
      return 'Received';
    case OrderStatus.preparing:
      return 'Preparing';
    case OrderStatus.ready:
      return 'Ready';
    case OrderStatus.completed:
      return 'Completed';
  }
}

final List<Order> orderHistory = [
  Order(
    id: '1',
    orderNumber: 'ORD-89210',
    date: DateTime.now().subtract(const Duration(days: 2, hours: 4)),
    status: OrderStatus.completed,
    items: [
      OrderItem(item: menuItems[0], quantity: 2), // Caramel Macchiato
      OrderItem(item: menuItems[3], quantity: 1), // Chocolate Croissant
    ],
    subtotal: 425.00,
    tax: 51.00,
    serviceFee: 25.00,
    total: 501.00,
    deliveryMethod: 'pickup',
    location: 'OrderEase Main Branch',
  ),
  Order(
    id: '2',
    orderNumber: 'ORD-89156',
    date: DateTime.now().subtract(const Duration(days: 5, hours: 1)),
    status: OrderStatus.completed,
    items: [
      OrderItem(item: menuItems[4], quantity: 1), // Avocado Toast
      OrderItem(item: menuItems[1], quantity: 1), // Iced Americano
    ],
    subtotal: 360.00,
    tax: 43.20,
    serviceFee: 50.00,
    total: 453.20,
    deliveryMethod: 'delivery',
    location: 'Home',
    address: '123 Acacia Street, Makati City',
  ),
];
