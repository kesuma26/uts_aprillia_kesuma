import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_data.dart';
import '../widgets/order_item.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appData = Provider.of<AppData>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Order'),
      ),
      body: Column(
        children: [
          Expanded(
            child: appData.orderItems.isEmpty
                ? const Center(
                    child: Text(
                      'Your order is empty',
                      style: TextStyle(fontSize: 18),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: appData.orderItems.length,
                    itemBuilder: (context, index) {
                      final orderItem = appData.orderItems[index];
                      return OrderItemWidget(
                        orderItem: orderItem,
                        onQuantityChanged: (newQuantity) {
                          appData.updateQuantity(orderItem.id, newQuantity);
                        },
                        onRemove: () {
                          appData.removeFromOrder(orderItem.id);
                        },
                      );
                    },
                  ),
          ),
          if (appData.orderItems.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest, // Updated
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Items:',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        appData.totalOrderItems.toString(),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Price:',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      Text(
                        'Rp${appData.totalOrderPrice.toStringAsFixed(0)}',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Order Confirmed'),
                            content: const Text('Thank you for your order!'),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  appData.clearOrder();
                                  Navigator.pop(context);
                                },
                                child: const Text('OK'),
                              ),
                            ],
                          ),
                        );
                      },
                      child: const Text('Place Order'),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}