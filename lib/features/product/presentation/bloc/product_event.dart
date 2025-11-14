part of 'product_bloc.dart';

abstract class ProductEvent extends Equatable {
  const ProductEvent();
  @override
  List<Object> get props => [];
}

class FetchProducts extends ProductEvent {}

class UpdateSearchQuery extends ProductEvent {
  final String query;
  const UpdateSearchQuery(this.query);
  @override
  List<Object> get props => [query];
}

class UpdateCategory extends ProductEvent {
  final String category;
  const UpdateCategory(this.category);
  @override
  List<Object> get props => [category];
}

class ChangePage extends ProductEvent {
  final int page;
  const ChangePage(this.page);
  @override
  List<Object> get props => [page];
}

class SortColumn extends ProductEvent {
  final ProductSortColumn column;
  const SortColumn(this.column);
  @override
  List<Object> get props => [column];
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