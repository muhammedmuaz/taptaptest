part of 'product_bloc.dart';

enum ProductStatus { initial, loading, success, failure }

class ProductState extends Equatable {
  const ProductState({
    this.status = ProductStatus.initial,
    this.products = const <Product>[],
    this.filteredProducts = const <Product>[],
    this.categories = const <String>[],
    this.currentCategory = "All",
    this.currentSearchQuery = "",
    this.error = "",
  });

  final ProductStatus status;
  final List<Product> products;
  final List<Product> filteredProducts;
  final List<String> categories;
  final String currentCategory;
  final String currentSearchQuery;
  final String error;

  ProductState copyWith({
    ProductStatus? status,
    List<Product>? products,
    List<Product>? filteredProducts,
    List<String>? categories,
    String? currentCategory,
    String? currentSearchQuery,
    String? error,
  }) {
    return ProductState(
      status: status ?? this.status,
      products: products ?? this.products,
      filteredProducts: filteredProducts ?? this.filteredProducts,
      categories: categories ?? this.categories,
      currentCategory: currentCategory ?? this.currentCategory,
      currentSearchQuery: currentSearchQuery ?? this.currentSearchQuery,
      error: error ?? this.error,
    );
  }

  @override
  List<Object> get props => [
        status,
        products,
        filteredProducts,
        categories,
        currentCategory,
        currentSearchQuery
      ];
}