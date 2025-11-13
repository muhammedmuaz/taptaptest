import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taptaptest/core/error/exceptions.dart';
import 'package:taptaptest/features/product/domain/entities/product.dart';

part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository productRepository;

  ProductBloc({required this.productRepository})
      : super(const ProductState()) {
    on<ProductsFetched>(_onProductsFetched);
    on<ProductSearched>(_onProductSearched);
    on<ProductFiltered>(_onProductFiltered);
    on<ProductAdded>(_onProductAdded);
    on<ProductUpdated>(_onProductUpdated);
  }

  Future<void> _onProductsFetched(
    ProductsFetched event, Emitter<ProductState> emit) async {
    emit(state.copyWith(status: ProductStatus.loading));
    try {
      final products = await productRepository.getProducts();
      final categories =
          products.map((p) => p.category).toSet().toList()..insert(0, "All");

      emit(state.copyWith(
        status: ProductStatus.success,
        products: products,
        filteredProducts: products,
        categories: categories,
        currentCategory: "All",
        currentSearchQuery: "",
        error: "", // Clear any previous error
      ));
    } on ApiExceptions catch (e) {
      // 'e.toString()' will now be the friendly message!
      emit(state.copyWith(status: ProductStatus.failure, error: e.toString()));
    } catch (e) {
      // Fallback for non-ApiExceptions
      emit(state.copyWith(status: ProductStatus.failure, error: "An unknown error occurred."));
    }
  }

  void _onProductSearched(ProductSearched event, Emitter<ProductState> emit) {
    emit(state.copyWith(currentSearchQuery: event.query));
    _runFilters(emit);
  }

  void _onProductFiltered(ProductFiltered event, Emitter<ProductState> emit) {
    emit(state.copyWith(currentCategory: event.category));
    _runFilters(emit);
  }

  void _runFilters(Emitter<ProductState> emit) {
    List<Product> filtered = List.from(state.products);
    
    if (state.currentCategory != "All") {
      filtered = filtered
          .where((p) => p.category == state.currentCategory)
          .toList();
    }
    
    if (state.currentSearchQuery.isNotEmpty) {
      filtered = filtered
          .where((p) => p.title
              .toLowerCase()
              .contains(state.currentSearchQuery.toLowerCase()))
          .toList();
    }

    emit(state.copyWith(filteredProducts: filtered));
  }

  Future<void> _onProductAdded(
    ProductAdded event, Emitter<ProductState> emit) async {
    try {
      final newProduct = await productRepository.addProduct(event.product);
      final updatedList = List<Product>.from(state.products)..add(newProduct);
      
      emit(state.copyWith(
        products: updatedList,
      ));
      _runFilters(emit); 
    } on ApiExceptions catch (e) {
      emit(state.copyWith(status: ProductStatus.failure, error: e.toString()));
    } catch (e) {
      emit(state.copyWith(status: ProductStatus.failure, error: "An unknown error occurred."));
    }
  }

  Future<void> _onProductUpdated(
    ProductUpdated event, Emitter<ProductState> emit) async {
     try {
      final updatedProduct = await productRepository.updateProduct(event.product);
      final updatedList = List<Product>.from(state.products);
      final index = updatedList.indexWhere((p) => p.id == updatedProduct.id);
      if (index != -1) {
        updatedList[index] = updatedProduct;
      }
      
      emit(state.copyWith(
        products: updatedList,
      ));
      _runFilters(emit);
    } on ApiExceptions catch (e) {
      emit(state.copyWith(status: ProductStatus.failure, error: e.toString()));
    } catch (e) {
      emit(state.copyWith(status: ProductStatus.failure, error: "An unknown error occurred."));
    }
  }
}