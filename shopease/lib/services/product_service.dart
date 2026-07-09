part of '../main.dart';

class ProductService {
  ProductService(this.firebaseStatus);

  final FirebaseStatus firebaseStatus;

  static const demoProducts = [
    Product(
      id: 'wireless-headphones',
      name: 'Aura Wireless Headphones',
      category: 'Electronics',
      description: 'Noise-reducing over-ear headphones with 40 hour battery.',
      price: 89.99,
      rating: 4.8,
      stock: 18,
      imageUrl:
          'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=900&q=80',
      isFeatured: true,
    ),
    Product(
      id: 'city-backpack',
      name: 'Everyday City Backpack',
      category: 'Fashion',
      description:
          'Water-resistant backpack with laptop sleeve and organizers.',
      price: 54.50,
      rating: 4.6,
      stock: 30,
      imageUrl:
          'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=900&q=80',
      isFeatured: true,
    ),
    Product(
      id: 'ceramic-mug-set',
      name: 'Ceramic Mug Set',
      category: 'Home',
      description: 'Minimal stoneware mugs for coffee, tea, and cocoa.',
      price: 28.00,
      rating: 4.7,
      stock: 42,
      imageUrl:
          'https://images.unsplash.com/photo-1514228742587-6b1558fcca3d?auto=format&fit=crop&w=900&q=80',
    ),
    Product(
      id: 'running-shoes',
      name: 'FlexRun Trainers',
      category: 'Sports',
      description: 'Lightweight running shoes with breathable mesh support.',
      price: 76.25,
      rating: 4.5,
      stock: 24,
      imageUrl:
          'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=900&q=80',
      isFeatured: true,
    ),
    Product(
      id: 'smart-watch',
      name: 'Pulse Smart Watch',
      category: 'Electronics',
      description:
          'Fitness, notifications, sleep tracking, and quick charging.',
      price: 129.99,
      rating: 4.4,
      stock: 16,
      imageUrl:
          'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=900&q=80',
    ),
    Product(
      id: 'desk-lamp',
      name: 'Focus LED Desk Lamp',
      category: 'Home',
      description: 'Dimmable lamp with warm, cool, and reading modes.',
      price: 34.99,
      rating: 4.6,
      stock: 35,
      imageUrl:
          'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?auto=format&fit=crop&w=900&q=80',
    ),
  ];

  Stream<List<Product>> watchProducts() {
    if (!firebaseStatus.isConnected) return Stream.value(demoProducts);
    return FirebaseFirestore.instance
        .collection('products')
        .orderBy('name')
        .snapshots()
        .map((snapshot) {
          final products = snapshot.docs.map(Product.fromSnapshot).toList();
          return products.isEmpty ? demoProducts : products;
        })
        .handleError((Object _) => demoProducts);
  }

  Future<void> seedDemoProducts() async {
    if (!firebaseStatus.isConnected) return;
    final batch = FirebaseFirestore.instance.batch();
    for (final product in demoProducts) {
      batch.set(
        FirebaseFirestore.instance.collection('products').doc(product.id),
        product.toMap(),
        SetOptions(merge: true),
      );
    }
    await batch.commit();
  }
}
