import 'package:flutter/material.dart';
import 'package:orderease/utils/sample_data.dart';

class CartItem {
  final MenuItem item;
  int quantity;

  CartItem({required this.item, required this.quantity});
}

class CartProvider extends ChangeNotifier {
  final List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => _cartItems;

  void addToCart(MenuItem item, [int quantity = 1]) {
    final existingIndex = _cartItems.indexWhere(
      (element) => element.item.id == item.id,
    );

    if (existingIndex >= 0) {
      _cartItems[existingIndex].quantity += quantity;
    } else {
      _cartItems.add(CartItem(item: item, quantity: quantity));
    }
    notifyListeners();
  }

  void updateQuantity(String itemId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(itemId);
      return;
    }

    final index = _cartItems.indexWhere((element) => element.item.id == itemId);
    if (index >= 0) {
      _cartItems[index].quantity = quantity;
      notifyListeners();
    }
  }

  void removeFromCart(String itemId) {
    _cartItems.removeWhere((element) => element.item.id == itemId);
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  int getCartCount() {
    return _cartItems.fold(0, (sum, item) => sum + item.quantity);
  }

  Map<String, double> getCartTotal() {
    double subtotal = _cartItems.fold(
      0,
      (sum, item) => sum + (item.item.price * item.quantity),
    );
    double tax = subtotal * 0.12; // 12% VAT
    double serviceFee =
        25.0; // Default pickup fee, logic might need adjustment based on delivery method
    double total = subtotal + tax + serviceFee;

    return {
      'subtotal': subtotal,
      'tax': tax,
      'serviceFee': serviceFee,
      'total': total,
    };
  }
}
