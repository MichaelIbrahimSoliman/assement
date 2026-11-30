
import 'package:flutter/material.dart';

import '../models/pizza.dart';
import '../models/order.dart';

class PizzaOrderController extends ChangeNotifier {
  // Queue counter stored in memory.
  // It resets when the application process restarts.
  static int _lastQueueNumber = 0;

  // Pizza menu
  final List<Pizza> menu = const [
    Pizza(
      id: 1,
      name: 'Margherita',
      description: 'Tomato sauce, mozzarella and basil',
      price: 120,
      image: '🍕',
    ),
    Pizza(
      id: 2,
      name: 'Pepperoni',
      description: 'Mozzarella and pepperoni',
      price: 160,
      image: '🍕',
    ),
    Pizza(
      id: 3,
      name: 'Chicken Pizza',
      description: 'Chicken, cheese and mushrooms',
      price: 180,
      image: '🍕',
    ),
    Pizza(
      id: 4,
      name: 'Vegetarian',
      description: 'Fresh vegetables and mozzarella',
      price: 140,
      image: '🍕',
    ),
    Pizza(
      id: 5,
      name: 'Seafood Pizza',
      description: 'Shrimp, seafood and cheese',
      price: 220,
      image: '🍕',
    ),
  ];

  // Shopping cart: Pizza ID -> Quantity
  final Map<int, int> _cart = {};

  Map<int, int> get cart => Map.unmodifiable(_cart);

  // Calculate total items
  int get totalQuantity {
    return _cart.values.fold(
      0,
      (total, quantity) => total + quantity,
    );
  }

  // Calculate total price
  double get totalPrice {
    double total = 0;

    for (final pizza in menu) {
      final quantity = _cart[pizza.id] ?? 0;
      total += pizza.price * quantity;
    }

    return total;
  }

  bool get hasItems => _cart.isNotEmpty;

  // Add pizza
  void addPizza(Pizza pizza) {
    _cart[pizza.id] = (_cart[pizza.id] ?? 0) + 1;
    notifyListeners();
  }

  // Remove pizza
  void removePizza(Pizza pizza) {
    final quantity = _cart[pizza.id] ?? 0;

    if (quantity == 0) return;

    if (quantity == 1) {
      _cart.remove(pizza.id);
    } else {
      _cart[pizza.id] = quantity - 1;
    }

    notifyListeners();
  }

  // Confirm order
  Order placeOrder() {
    if (!hasItems) {
      throw StateError('Your cart is empty!');
    }

    // Generate queue number
    _lastQueueNumber++;

    final queueNumber = _lastQueueNumber;

    // Create order items before clearing cart
    final orderItems = menu
        .where((pizza) => (_cart[pizza.id] ?? 0) > 0)
        .map(
          (pizza) => OrderItem(
            pizzaName: pizza.name,
            price: pizza.price,
            quantity: _cart[pizza.id]!,
          ),
        )
        .toList();

    final quantity = totalQuantity;
    final price = totalPrice;

    // Preparation time:
    // 15 minutes basic preparation
    // 5 minutes for each customer ahead
    // 3 minutes for each pizza in this order
    final preparationMinutes =
        15 + ((queueNumber - 1) * 5) + (quantity * 3);

    final expectedReadyTime = DateTime.now().add(
      Duration(minutes: preparationMinutes),
    );

    final order = Order(
      queueNumber: queueNumber,
      items: orderItems,
      totalPrice: price,
      totalQuantity: quantity,
      preparationMinutes: preparationMinutes,
      expectedReadyTime: expectedReadyTime,
    );

    // Empty cart after successful order
    _cart.clear();

    notifyListeners();

    return order;
  }
}
