import 'package:flutter/material.dart';
import 'models/cart.dart';
import 'screens/home_screen.dart';
import 'screens/product_list_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/cart_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final Cart cart = Cart();

  void onCartUpdated() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A73E8),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1A73E8),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(
              builder: (_) => HomeScreen(cart: cart, onCartUpdated: onCartUpdated),
            );
          case '/products':
            return MaterialPageRoute(
              builder: (_) => ProductListScreen(cart: cart, onCartUpdated: onCartUpdated),
            );
          case '/detail':
            return MaterialPageRoute(
              builder: (_) => ProductDetailScreen(
                cart: cart,
                onCartUpdated: onCartUpdated,
              ),
              settings: settings,
            );
          case '/cart':
            return MaterialPageRoute(
              builder: (_) => CartScreen(cart: cart, onCartUpdated: onCartUpdated),
            );
          default:
            return MaterialPageRoute(
              builder: (_) => HomeScreen(cart: cart, onCartUpdated: onCartUpdated),
            );
        }
      },
    );
  }
}
