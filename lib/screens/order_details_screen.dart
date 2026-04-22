import 'package:flutter/material.dart';

import '../models/order.dart';
import '../widgets/section_header.dart';

class OrderDetailsScreen extends StatelessWidget {
  final Order order;

  const OrderDetailsScreen({
    super.key,
    required this.order,
  });

  String _formatDateTime(DateTime dateTime) {
    final day = dateTime.day.toString().padLeft(2, '0');
    final month = dateTime.month.toString().padLeft(2, '0');
    final year = dateTime.year;
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$day/$month/$year $hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Order Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader(title: 'Order Summary'),
                    const SizedBox(height: 8),
                    Text(
                      'Placed on: ${_formatDateTime(order.createdAt)}',
                      style: const TextStyle(color: Color(0xFF6A6F8E)),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Total: ₹${order.totalPrice.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF3B40D2),
                        fontSize: 17,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader(title: 'User Details'),
                    const SizedBox(height: 10),
                    Text('Name: ${order.userName}'),
                    const SizedBox(height: 6),
                    Text('Address: ${order.address}'),
                    const SizedBox(height: 6),
                    Text('Phone: ${order.phoneNumber}'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            const SectionHeader(title: 'Products'),
            const SizedBox(height: 8),
            ...order.items.map(
              (item) => Card(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          item.product.imageUrl,
                          width: 66,
                          height: 66,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 66,
                              height: 66,
                              color: const Color(0xFFEDEFFF),
                              child: const Icon(
                                Icons.broken_image_outlined,
                                color: Color(0xFF8B90C9),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.product.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text('Qty: ${item.quantity}'),
                            const SizedBox(height: 4),
                            Text('₹${item.lineTotal.toStringAsFixed(0)}'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
