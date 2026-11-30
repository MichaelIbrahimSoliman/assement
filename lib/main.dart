
import 'package:flutter/material.dart';
import 'screens/pizza_menu_page.dart';

void main() {
  runApp(const PizzaShopApp());
}

class PizzaShopApp extends StatelessWidget {
  const PizzaShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Pizza Shop',

      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepOrange,
      ),

      home: const PizzaMenuPage(),
    );
  }
}
