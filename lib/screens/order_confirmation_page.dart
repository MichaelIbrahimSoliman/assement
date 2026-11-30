
import 'package:flutter/material.dart';
import '../models/order.dart';

class OrderConfirmationPage extends StatelessWidget {
  final Order order;

  const OrderConfirmationPage({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    final formattedTime = TimeOfDay.fromDateTime(
      order.expectedReadyTime,
    ).format(context);

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F0),

      appBar: AppBar(
        title: const Text('Order Confirmation'),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Card(
            elevation: 5,

            child: Padding(
              padding: const EdgeInsets.all(25),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 85,
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    'Thank You!',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Your order has been received successfully!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16),
                  ),

                  const Divider(height: 35),

                  const Text(
                    'Your Queue Number',
                    style: TextStyle(fontSize: 18),
                  ),

                  Text(
                    '#${order.queueNumber}',
                    style: const TextStyle(
                      fontSize: 55,
                      color: Colors.deepOrange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Divider(height: 30),

                  // Ordered pizza details
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Your Order:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  ...order.items.map((item) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 6,
                      ),

                      child: Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,

                        children: [
                          Expanded(
                            child: Text(
                              '${item.quantity} x ${item.pizzaName}',
                            ),
                          ),

                          Text(
                            '${(item.price * item.quantity).toStringAsFixed(2)} EGP',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),

                  const Divider(height: 30),

                  infoRow(
                    'Total Pizzas',
                    '${order.totalQuantity}',
                  ),

                  infoRow(
                    'Total Price',
                    '${order.totalPrice.toStringAsFixed(2)} EGP',
                  ),

                  infoRow(
                    'Waiting Time',
                    '${order.preparationMinutes} minutes',
                  ),

                  infoRow(
                    'Expected Ready Time',
                    formattedTime,
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 50,

                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,
                        foregroundColor: Colors.white,
                      ),

                      child: const Text(
                        'Back to Menu',
                        style: TextStyle(fontSize: 17),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 14),
            ),
          ),

          const SizedBox(width: 8),

          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
