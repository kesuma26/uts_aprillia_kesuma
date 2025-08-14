import 'package:flutter/material.dart';
import '../models/order.dart';

class OrderItemWidget extends StatelessWidget {
  final OrderItem orderItem;
  final Function(int) onQuantityChanged;
  final VoidCallback onRemove;

  const OrderItemWidget({
    super.key,
    required this.orderItem,
    required this.onQuantityChanged,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                orderItem.imagePath,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    orderItem.name,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    'Rp${orderItem.price.toStringAsFixed(0)}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: () {
                    onQuantityChanged(orderItem.quantity - 1);
                  },
                ),
                Text(orderItem.quantity.toString()),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    onQuantityChanged(orderItem.quantity + 1);
                  },
                ),
              ],
            ),
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: onRemove,
            ),
          ],
        ),
      ),
    );
  }
}