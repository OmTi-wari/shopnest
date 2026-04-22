import 'package:flutter/material.dart';

import '../data/products.dart';
import '../models/cart_item.dart';
import '../models/order.dart';
import '../models/product.dart';
import '../widgets/category_chip.dart';
import '../widgets/product_card.dart';
import '../widgets/section_header.dart';
import 'cart_screen.dart';
import 'product_detail_screen.dart';
import 'profile_screen.dart';

class ProductScreen extends StatefulWidget {
  final bool initialDealsOnly;

  const ProductScreen({
    super.key,
    this.initialDealsOnly = false,
  });

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  final List<CartItem> _cartItems = [];
  final List<Order> _orders = [];
  final Set<String> _wishlistedIds = {};
  final List<String> _categories = [
    'All',
    'Shoes',
    'Clothing',
    'Electronics',
    'Accessories',
  ];

  String _selectedCategory = 'All';
  String _searchQuery = '';
  bool _showOnlyDeals = false;
  String _lastUserName = 'Guest User';

  @override
  void initState() {
    super.initState();
    _showOnlyDeals = widget.initialDealsOnly;
  }

  int get _cartCount {
    return _cartItems.fold<int>(
      0,
      (sum, item) => sum + item.quantity,
    );
  }

  List<Product> get _filteredProducts {
    return dummyProducts.where((product) {
      final matchesCategory =
          _selectedCategory == 'All' || product.category == _selectedCategory;
      final matchesSearch = product.name
          .toLowerCase()
          .contains(_searchQuery.toLowerCase());
      final matchesDeal = !_showOnlyDeals || product.isOnDeal;

      return matchesCategory && matchesSearch && matchesDeal;
    }).toList(growable: false);
  }

  void _addToCart(Product product) {
    final existingIndex =
        _cartItems.indexWhere((item) => item.product.id == product.id);

    setState(() {
      if (existingIndex >= 0) {
        final existingItem = _cartItems[existingIndex];
        _cartItems[existingIndex] = existingItem.copyWith(
          quantity: existingItem.quantity + 1,
        );
      } else {
        _cartItems.add(CartItem(product: product));
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} added to cart'),
        duration: const Duration(milliseconds: 900),
      ),
    );
  }

  void _updateQuantity(Product product, int nextQuantity) {
    final index = _cartItems.indexWhere((item) => item.product.id == product.id);
    if (index < 0) {
      return;
    }

    setState(() {
      if (nextQuantity <= 0) {
        _cartItems.removeAt(index);
      } else {
        _cartItems[index] = _cartItems[index].copyWith(quantity: nextQuantity);
      }
    });
  }

  void _toggleWishlist(Product product) {
    setState(() {
      if (_wishlistedIds.contains(product.id)) {
        _wishlistedIds.remove(product.id);
      } else {
        _wishlistedIds.add(product.id);
      }
    });
  }

  void _handleCheckoutSuccess(Order order) {
    setState(() {
      _orders.add(order);
      _lastUserName = order.userName;
      _cartItems.clear();
    });
  }

  void _openProfileScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProfileScreen(
          userName: _lastUserName,
          recentOrders: _orders.reversed.toList(growable: false),
        ),
      ),
    );
  }

  void _openCartScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CartScreen(
          cartItems: _cartItems,
          onQuantityChanged: _updateQuantity,
          onCheckoutSuccess: _handleCheckoutSuccess,
        ),
      ),
    ).then((_) => setState(() {}));
  }

  void _openFiltersSheet() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: const Color(0xFFF7F8FF),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, modalSetState) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Quick Filters',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SwitchListTile(
                    value: _showOnlyDeals,
                    onChanged: (value) {
                      modalSetState(() {
                        _showOnlyDeals = value;
                      });
                      setState(() {
                        _showOnlyDeals = value;
                      });
                    },
                    title: const Text('Show only deal products'),
                    secondary: const Icon(Icons.local_fire_department_outlined),
                    contentPadding: EdgeInsets.zero,
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _openDetail(Product product) {
    Navigator.push(
      context,
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 320),
        pageBuilder: (_, animation, secondaryAnimation) => FadeTransition(
          opacity: animation,
          child: ProductDetailScreen(
            product: product,
            allProducts: dummyProducts,
            onAddToCart: () => _addToCart(product),
            onBuyNow: () {
              _addToCart(product);
              _openCartScreen();
            },
            onOpenCart: _openCartScreen,
            cartCount: _cartCount,
            isWishlisted: _wishlistedIds.contains(product.id),
            onToggleWishlist: () => _toggleWishlist(product),
          ),
        ),
      ),
    );
  }

  Widget _searchAndFilterRow() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            onChanged: (value) {
              setState(() {
                _searchQuery = value;
              });
            },
            decoration: const InputDecoration(
              hintText: 'Search products',
              prefixIcon: Icon(Icons.search_rounded),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE2E4FF)),
          ),
          child: IconButton(
            onPressed: _openFiltersSheet,
            icon: const Icon(Icons.tune_rounded),
          ),
        ),
      ],
    );
  }

  Widget _categoryRow() {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        separatorBuilder: (_, index) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final category = _categories[index];
          return CategoryChip(
            label: category,
            selected: category == _selectedCategory,
            onTap: () {
              setState(() {
                _selectedCategory = category;
              });
            },
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final products = _filteredProducts;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Discover'),
        actions: [
          IconButton(
            onPressed: _openProfileScreen,
            icon: const Icon(Icons.person_outline_rounded),
          ),
          IconButton(
            onPressed: _openCartScreen,
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.shopping_bag_outlined),
                if (_cartCount > 0)
                  Positioned(
                    top: -6,
                    right: -6,
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: const BoxDecoration(
                        color: Color(0xFFFF6B6B),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        _cartCount.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _searchAndFilterRow(),
            const SizedBox(height: 16),
            _categoryRow(),
            const SizedBox(height: 16),
            SectionHeader(
              title: _showOnlyDeals ? 'Top Deals' : 'All Products',
              subtitle: '${products.length} items available',
            ),
            const SizedBox(height: 12),
            Expanded(
              child: products.isEmpty
                  ? const Center(
                      child: Text(
                        'No products found for your filters.',
                        style: TextStyle(color: Color(0xFF6A6F8E)),
                      ),
                    )
                  : GridView.builder(
                      itemCount: products.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 14,
                        childAspectRatio: 0.57,
                      ),
                      itemBuilder: (context, index) {
                        final product = products[index];

                        return ProductCard(
                          product: product,
                          onTap: () => _openDetail(product),
                          onAddToCart: () => _addToCart(product),
                          isWishlisted: _wishlistedIds.contains(product.id),
                          onToggleWishlist: () => _toggleWishlist(product),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
