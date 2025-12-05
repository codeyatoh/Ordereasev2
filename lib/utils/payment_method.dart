enum PaymentMethodType { cashOnPickup, creditDebitCard, eWallet }

enum EWalletProvider { gcash, maya }

class PaymentMethod {
  final PaymentMethodType type;
  final EWalletProvider? eWalletProvider;

  PaymentMethod({required this.type, this.eWalletProvider});

  String get displayName {
    switch (type) {
      case PaymentMethodType.cashOnPickup:
        return 'Cash on Pickup';
      case PaymentMethodType.creditDebitCard:
        return 'Credit/Debit Card';
      case PaymentMethodType.eWallet:
        if (eWalletProvider == EWalletProvider.gcash) {
          return 'GCash';
        } else if (eWalletProvider == EWalletProvider.maya) {
          return 'Maya';
        }
        return 'E-Wallet';
    }
  }

  PaymentMethod copyWith({
    PaymentMethodType? type,
    EWalletProvider? eWalletProvider,
  }) {
    return PaymentMethod(
      type: type ?? this.type,
      eWalletProvider: eWalletProvider ?? this.eWalletProvider,
    );
  }
}
