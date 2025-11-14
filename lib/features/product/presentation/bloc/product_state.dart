part of 'product_bloc.dart';

enum ProductStatus { initial, loading, success, failure }

enum ProductSortColumn { id, name, category, price, stock }

class ProductState extends Equatable {
  const ProductState({
    this.status = ProductStatus.initial,
    this.products = const <Product>[],
    this.filteredProducts = const <Product>[],
    this.categories = const <String>[],
    this.currentCategory = "All",
    this.currentSearchQuery = "",
    this.error = "",
    this.totalProducts = 0,
    this.currentPage = 1,
    this.productsPerPage = 20,
    this.sortColumn,
    this.sortAscending = true,
  });

  final ProductStatus status;
  final List<Product> products;
  final List<Product> filteredProducts;
  final List<String> categories;
  final String currentCategory;
  final String currentSearchQuery;
  final String error;
  final int totalProducts;
  final int currentPage;
  final int productsPerPage;
  final ProductSortColumn? sortColumn;
  final bool sortAscending;
  int get totalPages => (totalProducts / productsPerPage).ceil();

  ProductState copyWith({
    ProductStatus? status,
    List<Product>? products,
    List<Product>? filteredProducts,
    List<String>? categories,
    String? currentCategory,
    String? currentSearchQuery,
    String? error,
    int? totalProducts,
    int? currentPage,
    ProductSortColumn? sortColumn,
    bool? sortAscending,
  }) {
    return ProductState(
      status: status ?? this.status,
      products: products ?? this.products,
      filteredProducts: filteredProducts ?? this.filteredProducts,
      categories: categories ?? this.categories,
      currentCategory: currentCategory ?? this.currentCategory,
      currentSearchQuery: currentSearchQuery ?? this.currentSearchQuery,
      error: error ?? this.error,
      totalProducts: totalProducts ?? this.totalProducts,
      currentPage: currentPage ?? this.currentPage,
      productsPerPage: this.productsPerPage,
      sortColumn: sortColumn ?? this.sortColumn,
      sortAscending: sortAscending ?? this.sortAscending,
    );
  }

  @override
  List<Object?> get props => [
        status,
        products,
        filteredProducts,
        categories,
        currentCategory,
        currentSearchQuery,
        error,
        totalProducts,
        currentPage,
        sortColumn,
        sortAscending,
      ];
}