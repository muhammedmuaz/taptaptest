import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final int id;
  final String title;
  final String category;
  final double price;
  final int stock;

  const Product({
    required this.id,
    required this.title,
    required this.category,
    required this.price,
    required this.stock,
  });

  Product copyWith({
    int? id,
    String? title,
    String? category,
    double? price,
    int? stock,
  }) {
    return Product(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      price: price ?? this.price,
      stock: stock ?? this.stock,
    );
  }

  factory Product.newProduct({
    required String title,
    required String category,
    required double price,
    required int stock,
  }) {
    return Product(
        id: 0,
        title: title,
        category: category,
        price: price,
        stock: stock);
  }

  @override
  List<Object?> get props => [id, title, category, price, stock];
}

abstract class ProductRepository {
  Future<Map<String, dynamic>> getProducts(int limit, int skip);
  
  Future<Map<String, dynamic>> searchProducts(String query, int limit, int skip);
  
  Future<Map<String, dynamic>> getProductsByCategory(String category, int limit, int skip);

  Future<Product> addProduct(Product product);
  Future<Product> updateProduct(Product product);
  Future<void> deleteProduct(int id);
}

