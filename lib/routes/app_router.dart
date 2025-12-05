import 'package:go_router/go_router.dart';
import 'package:orderease/screens/cart_screen.dart';
import 'package:orderease/screens/checkout_screen.dart';
import 'package:orderease/screens/favorites_screen.dart';
import 'package:orderease/screens/home_screen.dart';
import 'package:orderease/screens/item_details_screen.dart';
import 'package:orderease/screens/login_screen.dart';
import 'package:orderease/screens/order_history_screen.dart';
import 'package:orderease/screens/order_status_screen.dart';
import 'package:orderease/screens/profile_screen.dart';
import 'package:orderease/screens/saved_addresses_screen.dart';
import 'package:orderease/screens/settings_screen.dart';
import 'package:orderease/screens/signup_screen.dart';
import 'package:orderease/screens/splash_screen.dart';
import 'package:orderease/screens/order_tracking_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    GoRoute(path: '/signup', builder: (context, state) => const SignupScreen()),
    GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
    GoRoute(
      path: '/item/:id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return ItemDetailsScreen(itemId: id);
      },
    ),
    GoRoute(path: '/cart', builder: (context, state) => const CartScreen()),
    GoRoute(
      path: '/checkout',
      builder: (context, state) => const CheckoutScreen(),
    ),
    GoRoute(
      path: '/orders',
      builder: (context, state) => const OrderTrackingScreen(),
    ),
    GoRoute(
      path: '/order-history',
      builder: (context, state) => const OrderHistoryScreen(),
    ),
    GoRoute(
      path: '/orders/:id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return OrderStatusScreen(orderId: id);
      },
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/favorites',
      builder: (context, state) => const FavoritesScreen(),
    ),
    GoRoute(
      path: '/saved-addresses',
      builder: (context, state) => const SavedAddressesScreen(),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
);
