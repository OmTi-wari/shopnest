import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../models/order.dart';
import 'success_screen.dart';

class PaymentScreen extends StatefulWidget {
  final List<CartItem> cartItems;
  final String userName;
  final String address;
  final String phoneNumber;
  final ValueChanged<Order> onPaymentSuccess;

  const PaymentScreen({
    super.key,
    required this.cartItems,
    required this.userName,
    required this.address,
    required this.phoneNumber,
    required this.onPaymentSuccess,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _selectedMethod = 'COD';

  double get _total {
    return widget.cartItems.fold<double>(
      0,
      (sum, item) => sum + item.lineTotal,
    );
  }

  void _payNow() {
    final order = Order(
      items: List<CartItem>.from(widget.cartItems),
      totalPrice: _total,
      userName: widget.userName,
      address: widget.address,
      phoneNumber: widget.phoneNumber,
      createdAt: DateTime.now(),
    );

    widget.onPaymentSuccess(order);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const SuccessScreen(),
      ),
    );
  }

  Widget _paymentOptionTile({
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final isSelected = _selectedMethod == title;

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () {
        setState(() {
          _selectedMethod = title;
        });
      },
      child: Container(
        margin: const EdgeInsets.fromLTRB(12, 8, 12, 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE9E7FF) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF6A62FF)
                : const Color(0xFFE1E3FF),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: const Color(0xFF4A50D1)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF25284A),
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Color(0xFF72789A),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: isSelected
                  ? const Color(0xFF5047E9)
                  : const Color(0xFF8A9AA0),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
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
                    const Text(
                      'Order Summary',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 10),
                    ...widget.cartItems.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                '${item.product.name} x${item.quantity}',
                                style: const TextStyle(
                                  color: Color(0xFF505775),
                                ),
                              ),
                            ),
                            Text(
                              '₹${item.lineTotal.toStringAsFixed(0)}',
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Divider(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          '₹${_total.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2E36CF),
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Card(
              child: Column(
                children: [
                  _paymentOptionTile(
                    title: 'COD',
                    subtitle: 'Pay after delivery',
                    icon: Icons.local_shipping_outlined,
                  ),
                  _paymentOptionTile(
                    title: 'UPI',
                    subtitle: 'Google Pay, PhonePe, BHIM',
                    icon: Icons.qr_code_2,
                  ),
                  _paymentOptionTile(
                    title: 'Card',
                    subtitle: 'Credit or Debit Card',
                    icon: Icons.credit_card_outlined,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _payNow,
                icon: const Icon(Icons.lock_outline),
                label: const Text('Pay Now'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
