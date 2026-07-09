part of '../main.dart';

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.rating,
    required this.stock,
    required this.imageUrl,
    this.isFeatured = false,
  });

  final String id;
  final String name;
  final String category;
  final String description;
  final double price;
  final double rating;
  final int stock;
  final String imageUrl;
  final bool isFeatured;

  factory Product.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    return Product(
      id: doc.id,
      name: data['name'] as String? ?? 'Unnamed product',
      category: data['category'] as String? ?? 'General',
      description: data['description'] as String? ?? '',
      price: (data['price'] as num? ?? 0).toDouble(),
      rating: (data['rating'] as num? ?? 4).toDouble(),
      stock: (data['stock'] as num? ?? 0).toInt(),
      imageUrl: data['imageUrl'] as String? ?? '',
      isFeatured: data['isFeatured'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'category': category,
      'description': description,
      'price': price,
      'rating': rating,
      'stock': stock,
      'imageUrl': imageUrl,
      'isFeatured': isFeatured,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }
}
