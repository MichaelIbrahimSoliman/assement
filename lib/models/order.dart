
class Order {
  final int queueNumber;
  final List<OrderItem> items;
  final double totalPrice;
  final int totalQuantity;
  final int preparationMinutes;
  final DateTime expectedReadyTime;

  const Order({
    required this.queueNumber,
    required this.items,
    required this.totalPrice,
    required this.totalQuantity,
    required this.preparationMinutes,
    required this.expectedReadyTime,
  });
}

class OrderItem {
  final String pizzaName;
  final double price;
  final int quantity;

  const OrderItem({
    required this.pizzaName,
    required this.price,
    required this.quantity,
  });
}
