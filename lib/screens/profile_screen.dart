import 'package:flutter/material.dart';

import '../models/order.dart';
import '../widgets/section_header.dart';
import 'order_details_screen.dart';

class ProfileScreen extends StatelessWidget {
  final String userName;
  final List<Order> recentOrders;

  const ProfileScreen({
    super.key,
    required this.userName,
    required this.recentOrders,
  });

  String _formatDateTime(DateTime dateTime) {
    final day = dateTime.day.toString().padLeft(2, '0');
    final month = dateTime.month.toString().padLeft(2, '0');
    final year = dateTime.year;
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$day/$month/$year $hour:$minute';
  }

  Widget _settingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: const Color(0xFFE9E7FF),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: const Color(0xFF4C44E6)),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () {},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFE8E7FF), Color(0xFFFDECF1)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Container(
                    width: 62,
                    height: 62,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: const Icon(
                      Icons.person,
                      color: Color(0xFF5148E8),
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          userName,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF202446),
                          ),
                        ),
                        const SizedBox(height: 3),
                        const Text(
                          'Happy Shopper',
                          style: TextStyle(
                            color: Color(0xFF646B8A),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const SectionHeader(
              title: 'Recent Orders',
            ),
            const SizedBox(height: 10),
            Expanded(
              child: recentOrders.isEmpty
                  ? const Center(
                      child: Text(
                        'No recent orders yet.',
                        style: TextStyle(color: Color(0xFF6A6F8E)),
                      ),
                    )
                  : ListView.separated(
                      itemCount: recentOrders.length,
                      separatorBuilder: (_, index) =>
                          const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final order = recentOrders[index];
                        final productNames = order.items
                            .map((item) => item.product.name)
                            .take(2)
                            .join(', ');

                        return InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => OrderDetailsScreen(order: order),
                              ),
                            );
                          },
                          borderRadius: BorderRadius.circular(16),
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    productNames,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'Total: ₹${order.totalPrice.toStringAsFixed(0)}',
                                    style: const TextStyle(
                                      color: Color(0xFF3C43D4),
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    _formatDateTime(order.createdAt),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF68708E),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 10),
            const SectionHeader(title: 'Settings'),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                child: Column(
                  children: [
                    _settingsTile(
                      icon: Icons.notifications_none,
                      title: 'Notifications',
                      subtitle: 'Manage push alerts',
                    ),
                    const Divider(height: 0),
                    _settingsTile(
                      icon: Icons.lock_outline,
                      title: 'Privacy',
                      subtitle: 'Control account privacy',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
