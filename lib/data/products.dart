import '../models/product.dart';

const List<Product> dummyProducts = [
  Product(
    id: 'p1',
  name: 'Nike Air Running Shoes',
  price: 5999,
  imageUrl:
    'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=900&q=80',
  description:
    'Breathable mesh upper with responsive cushioning for everyday runs. Built for comfort, grip, and modern street style.',
    category: 'Shoes',
  rating: 4.7,
  reviewCount: 432,
    isOnDeal: true,
  ),
  Product(
    id: 'p2',
  name: 'Classic White Cotton T-Shirt',
  price: 999,
  imageUrl:
    'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?auto=format&fit=crop&w=900&q=80',
  description:
    'Soft premium cotton tee with a relaxed fit and clean silhouette. A wardrobe staple for minimal everyday looks.',
    category: 'Clothes',
  rating: 4.4,
  reviewCount: 221,
  ),
  Product(
    id: 'p3',
  name: 'Smart Fitness Watch Pro',
  price: 7499,
  imageUrl:
    'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=900&q=80',
  description:
    'Track workouts, heart rate, and sleep with a vivid AMOLED display. Stay connected with notifications on the go.',
    category: 'Electronics',
  rating: 4.6,
  reviewCount: 390,
    isOnDeal: true,
  ),
  Product(
    id: 'p4',
    name: 'Wireless Headphones',
  price: 4499,
  imageUrl:
    'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=900&q=80',
  description:
    'Deep bass and active noise isolation in a lightweight over-ear design. Enjoy all-day listening with long battery life.',
    category: 'Electronics',
  rating: 4.5,
  reviewCount: 278,
  ),
  Product(
    id: 'p5',
  name: 'Canvas Casual Backpack',
  price: 2799,
  imageUrl:
    'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?auto=format&fit=crop&w=900&q=80',
  description:
    'Durable canvas backpack with multiple compartments for work and travel. Stylish, lightweight, and roomy.',
  category: 'Accessories',
  rating: 4.3,
  reviewCount: 162,
  ),
  Product(
    id: 'p6',
  name: 'Adidas Court Sneakers',
  price: 5299,
  imageUrl:
    'https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?auto=format&fit=crop&w=900&q=80',
  description:
    'Crisp court-inspired sneakers with cushioned footbed and classic profile. Ideal for both sporty and casual outfits.',
    category: 'Shoes',
  rating: 4.6,
  reviewCount: 301,
  ),
  Product(
  id: 'p7',
  name: 'Slim Fit Denim Jacket',
  price: 3299,
  imageUrl:
    'https://images.unsplash.com/photo-1543076447-215ad9ba6923?auto=format&fit=crop&w=900&q=80',
  description:
    'Structured slim fit denim jacket with refined stitching and premium wash. Layer up in style all season long.',
  category: 'Clothing',
  rating: 4.2,
  reviewCount: 149,
  ),
  Product(
  id: 'p8',
  name: 'Leather Analog Wrist Watch',
  price: 3899,
  imageUrl:
    'https://images.unsplash.com/photo-1524805444758-089113d48a6d?auto=format&fit=crop&w=900&q=80',
  description:
    'Elegant analog watch with a genuine leather strap and polished metal frame. A timeless accessory for any look.',
  category: 'Accessories',
  rating: 4.5,
  reviewCount: 207,
  isOnDeal: true,
  ),
  Product(
  id: 'p9',
  name: 'Bluetooth Portable Speaker',
  price: 3599,
  imageUrl:
    'https://images.unsplash.com/photo-1589003077984-894e133dabab?auto=format&fit=crop&w=900&q=80',
  description:
    'Rich stereo sound in a compact waterproof body. Perfect for home, travel, and weekend parties.',
  category: 'Electronics',
  rating: 4.4,
  reviewCount: 245,
  ),
  Product(
  id: 'p10',
  name: 'Premium Sunglasses',
  price: 1899,
  imageUrl:
    'https://images.unsplash.com/photo-1511499767150-a48a237f0083?auto=format&fit=crop&w=900&q=80',
  description:
    'UV-protected sunglasses with lightweight frame and sharp modern finish. Designed for comfort and everyday wear.',
  category: 'Accessories',
  rating: 4.1,
  reviewCount: 118,
  isOnDeal: true,
  ),
  Product(
  id: 'p11',
  name: 'Women Floral Summer Dress',
  price: 2599,
  imageUrl:
    'https://images.unsplash.com/photo-1495385794356-15371f348c31?auto=format&fit=crop&w=900&q=80',
  description:
    'Flowy floral dress crafted for comfort and elegance. Soft fabric and flattering cut for effortless style.',
  category: 'Clothing',
  rating: 4.6,
  reviewCount: 332,
  ),
  Product(
  id: 'p12',
  name: 'Gaming Mechanical Keyboard',
  price: 4999,
  imageUrl:
    'https://images.unsplash.com/photo-1618384887929-16ec33fab9ef?auto=format&fit=crop&w=900&q=80',
  description:
    'Tactile mechanical switches with RGB lighting and durable frame. Built for speed, precision, and long sessions.',
  category: 'Electronics',
  rating: 4.7,
  reviewCount: 415,
  ),
  Product(
  id: 'p13',
  name: 'Running Sports Shorts',
  price: 1299,
  imageUrl:
    'https://images.unsplash.com/photo-1565693413579-8f9c1f6f8f5e?auto=format&fit=crop&w=900&q=80',
  description:
    'Breathable stretch shorts designed for active movement and daily workouts. Lightweight feel with secure pockets.',
  category: 'Clothing',
  rating: 4.3,
  reviewCount: 176,
  isOnDeal: true,
  ),
  Product(
  id: 'p14',
  name: 'Minimal Leather Wallet',
  price: 1499,
  imageUrl:
    'https://images.unsplash.com/photo-1627123424574-724758594e93?auto=format&fit=crop&w=900&q=80',
  description:
    'Compact leather wallet with smart card slots and premium finish. Keeps essentials organized in a slim profile.',
  category: 'Accessories',
  rating: 4.2,
  reviewCount: 143,
  ),
  Product(
  id: 'p15',
  name: 'Puma Street Runner Shoes',
  price: 4899,
  imageUrl:
    'https://images.unsplash.com/photo-1463100099107-aa0980c362e6?auto=format&fit=crop&w=900&q=80',
  description:
    'Performance-inspired street runners with bold design and cushioned sole. Perfect balance of style and comfort.',
  category: 'Shoes',
  rating: 4.5,
  reviewCount: 298,
  ),
  Product(
  id: 'p16',
  name: 'Noise Cancelling Earbuds',
  price: 3999,
  imageUrl:
    'https://images.unsplash.com/photo-1590658268037-6bf12165a8df?auto=format&fit=crop&w=900&q=80',
  description:
    'True wireless earbuds with crisp call quality and active noise cancellation. Fast charging for uninterrupted audio.',
  category: 'Electronics',
  rating: 4.4,
  reviewCount: 267,
  isOnDeal: true,
  ),
];