part of 'product_bloc.dart';

abstract class ProductEvent extends Equatable {
  const ProductEvent();
  @override
  List<Object> get props => [];
}

class ProductsFetched extends ProductEvent {}

class ProductSearched extends ProductEvent {
  final String query;
  const ProductSearched(this.query);
  @override
  List<Object> get props => [query];
}

class ProductFiltered extends ProductEvent {
  final String category;
  final bool? inStock;
  const ProductFiltered({this.category = "All", this.inStock});
  @override
  List<Object> get props => [category];
}

class ProductAdded extends ProductEvent {
  final Product product;
  const ProductAdded(this.product);
  @override
  List<Object> get props => [product];
}

class ProductUpdated extends ProductEvent {
  final Product product;
  const ProductUpdated(this.product);
  @override
  List<Object> get props => [product];
}