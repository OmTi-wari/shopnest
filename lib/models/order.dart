import 'cart_item.dart';
import 'product.dart';

class Order {
  final List<CartItem> items;
  final double totalPrice;
  final String userName;
  final String address;
  final String phoneNumber;
  final DateTime createdAt;

  const Order({
    required this.items,
    required this.totalPrice,
    required this.userName,
    required this.address,
    required this.phoneNumber,
    required this.createdAt,
  });

  List<Product> get products =>
      items.map((cartItem) => cartItem.product).toList(growable: false);
}
