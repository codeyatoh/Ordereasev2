import 'package:flutter/material.dart';
import 'package:orderease/utils/contact_info.dart';
import 'package:orderease/utils/payment_method.dart';

class CheckoutProvider with ChangeNotifier {
  ContactInfo? _contactInfo;
  PaymentMethod? _paymentMethod;

  ContactInfo? get contactInfo => _contactInfo;
  PaymentMethod? get paymentMethod => _paymentMethod;

  void updateContactInfo(String fullName, String phoneNumber) {
    _contactInfo = ContactInfo(fullName: fullName, phoneNumber: phoneNumber);
    notifyListeners();
  }

  void updatePaymentMethod(
    PaymentMethodType type, {
    EWalletProvider? eWalletProvider,
  }) {
    _paymentMethod = PaymentMethod(
      type: type,
      eWalletProvider: eWalletProvider,
    );
    notifyListeners();
  }

  bool get isContactInfoValid {
    return _contactInfo != null && _contactInfo!.isValid;
  }

  bool get isPaymentMethodValid {
    if (_paymentMethod == null) return false;

    // If e-wallet is selected, ensure a provider is selected
    if (_paymentMethod!.type == PaymentMethodType.eWallet) {
      return _paymentMethod!.eWalletProvider != null;
    }

    return true;
  }

  bool get isReadyToCheckout {
    return isContactInfoValid && isPaymentMethodValid;
  }

  void clearCheckout() {
    _contactInfo = null;
    _paymentMethod = null;
    notifyListeners();
  }
}
