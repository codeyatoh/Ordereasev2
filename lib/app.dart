import 'package:flutter/material.dart';
import 'package:orderease/providers/cart_provider.dart';
import 'package:orderease/providers/checkout_provider.dart';
import 'package:orderease/providers/favorites_provider.dart';
import 'package:orderease/routes/app_router.dart';
import 'package:orderease/theme/app_theme.dart';
import 'package:provider/provider.dart';

class OrderEaseApp extends StatelessWidget {
  const OrderEaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => CheckoutProvider()),
      ],
      child: MaterialApp.router(
        title: 'OrderEase',
        theme: AppTheme.themeData,
        routerConfig: appRouter,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
