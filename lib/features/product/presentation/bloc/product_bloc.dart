import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taptaptest/core/error/exceptions.dart';
import 'package:taptaptest/features/product/domain/entities/product.dart';
part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository productRepository;

  ProductBloc({required this.productRepository}) : super(const ProductState()) {
    on<FetchProducts>(_onFetchProducts);
    on<UpdateSearchQuery>(_onUpdateSearchQuery);
    on<UpdateCategory>(_onUpdateCategory);
    on<ChangePage>(_onChangePage);
    on<SortColumn>(_onSortColumn);
    on<ProductAdded>(_onProductAdded);
    on<ProductUpdated>(_onProductUpdated);
    add(FetchProducts());
  }

  Future<void> _onFetchProducts(
    FetchProducts event,
    Emitter<ProductState> emit,
  ) async {
    emit(state.copyWith(status: ProductStatus.loading));

    try {
      final skip = (state.currentPage - 1) * state.productsPerPage;
      final limit = state.productsPerPage;

      Map<String, dynamic> response;
      if (state.currentSearchQuery.isNotEmpty) {
        response = await productRepository.searchProducts(
          state.currentSearchQuery,
          limit,
          skip,
        );
      } else if (state.currentCategory != "All") {
        response = await productRepository.getProductsByCategory(
          state.currentCategory,
          limit,
          skip,
        );
      } else {
        response = await productRepository.getProducts(limit, skip);
      }
      final List<Product> products = response['products'];
      final int totalProducts = response['total'];
      List<String> categories = state.categories;
      if (categories.isEmpty &&
          state.currentSearchQuery.isEmpty &&
          state.currentCategory == "All") {
        final allProducts = await productRepository.getProducts(
          100,
          0,
        );
        categories =
            (allProducts['products'] as List<Product>)
                .map((p) => p.category)
                .toSet()
                .toList()
              ..insert(0, "All");
      }
      final sortedProducts = _applySorting(
        products,
        state.sortColumn,
        state.sortAscending,
      );

      emit(
        state.copyWith(
          status: ProductStatus.success,
          products: products,
          filteredProducts: sortedProducts,
          totalProducts: totalProducts,
          categories: categories,
          error: "",
        ),
      );
    } on ApiExceptions catch (e) {
      emit(state.copyWith(status: ProductStatus.failure, error: e.toString()));
    } catch (e) {
      emit(
        state.copyWith(
          status: ProductStatus.failure,
          error: "An unknown error occurred.",
        ),
      );
    }
  }

  void _onUpdateSearchQuery(
    UpdateSearchQuery event,
    Emitter<ProductState> emit,
  ) {
    emit(
      state.copyWith(
        currentSearchQuery: event.query,
        currentPage: 1,
        currentCategory: "All",
      ),
    );
    add(FetchProducts());
  }

  void _onUpdateCategory(UpdateCategory event, Emitter<ProductState> emit) {
    emit(
      state.copyWith(
        currentCategory: event.category,
        currentPage: 1,
        currentSearchQuery: "",
      ),
    );
    add(FetchProducts());
  }

  void _onChangePage(ChangePage event, Emitter<ProductState> emit) {
    emit(state.copyWith(currentPage: event.page));
    add(FetchProducts());
  }

  void _onSortColumn(SortColumn event, Emitter<ProductState> emit) {
    ProductSortColumn newSortColumn = event.column;
    bool newSortAscending = true;

    if (state.sortColumn == newSortColumn) {
      newSortAscending = !state.sortAscending;
    }

    final sortedList = _applySorting(
      state.products, 
      newSortColumn,
      newSortAscending,
    );
    emit(
      state.copyWith(
        filteredProducts: sortedList,
        sortColumn: newSortColumn,
        sortAscending: newSortAscending,
      ),
    );
  }

  List<Product> _applySorting(
    List<Product> products,
    ProductSortColumn? column,
    bool ascending,
  ) {
    if (column == null) {
      return List.from(products);
    }

    final sortedList = List<Product>.from(products);
    int multiplier = ascending ? 1 : -1;

    switch (column) {
      case ProductSortColumn.id:
        sortedList.sort((a, b) => a.id.compareTo(b.id) * multiplier);
        break;
      case ProductSortColumn.name:
        sortedList.sort((a, b) => a.title.compareTo(b.title) * multiplier);
        break;
      case ProductSortColumn.category:
        sortedList.sort(
          (a, b) => a.category.compareTo(b.category) * multiplier,
        );
        break;
      case ProductSortColumn.price:
        sortedList.sort((a, b) => a.price.compareTo(b.price) * multiplier);
        break;
      case ProductSortColumn.stock:
        sortedList.sort((a, b) => a.stock.compareTo(b.stock) * multiplier);
        break;
    }
    return sortedList;
  }

  Future<void> _onProductAdded(
    ProductAdded event,
    Emitter<ProductState> emit,
  ) async {
    try {
      await productRepository.addProduct(event.product);
      add(FetchProducts());
    } on ApiExceptions catch (e) {
      emit(state.copyWith(status: ProductStatus.failure, error: e.toString()));
    } catch (e) {
      emit(
        state.copyWith(
          status: ProductStatus.failure,
          error: "An unknown error occurred.",
        ),
      );
    }
  }

  Future<void> _onProductUpdated(
    ProductUpdated event,
    Emitter<ProductState> emit,
  ) async {
    try {
      await productRepository.updateProduct(event.product);
      add(FetchProducts());
    } on ApiExceptions catch (e) {
      emit(state.copyWith(status: ProductStatus.failure, error: e.toString()));
    } catch (e) {
      emit(
        state.copyWith(
          status: ProductStatus.failure,
          error: "An unknown error occurred.",
        ),
      );
    }
  }
}
