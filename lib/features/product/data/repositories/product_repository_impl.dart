import 'dart:io';
import 'package:taptaptest/core/error/exceptions.dart';
import 'package:taptaptest/features/product/data/datasources/product_api_datasource.dart';
import 'package:taptaptest/features/product/data/models/product_model.dart';
import 'package:taptaptest/features/product/domain/entities/product.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductApiDataSource dataSource;

  ProductRepositoryImpl(this.dataSource);

  @override
  Future<Map<String, dynamic>> getProducts(int limit, int skip) async {
    try {
      final response = await dataSource.getProducts(limit, skip);
      return {'products': response.products, 'total': response.total};
    } on ApiExceptions {
      rethrow;
    } on SocketException {
      throw FetchDataException("No Internet connection.");
    } catch (e) {
      throw ApiExceptions("Repository error: ${e.toString()}");
    }
  }

  @override
  Future<Map<String, dynamic>> searchProducts(String query, int limit, int skip) async {
     try {
      final response = await dataSource.searchProducts(query, limit, skip);
      return {'products': response.products, 'total': response.total};
    } on ApiExceptions {
      rethrow;
    } on SocketException {
      throw FetchDataException("No Internet connection.");
    } catch (e) {
      throw ApiExceptions("Repository error: ${e.toString()}");
    }
  }

  @override
  Future<Map<String, dynamic>> getProductsByCategory(String category, int limit, int skip) async {
     try {
      final response = await dataSource.getProductsByCategory(category, limit, skip);
      return {'products': response.products, 'total': response.total};
    } on ApiExceptions {
      rethrow;
    } on SocketException {
      throw FetchDataException("No Internet connection.");
    } catch (e) {
      throw ApiExceptions("Repository error: ${e.toString()}");
    }
  }


  @override
  Future<Product> addProduct(Product product) async {
    try {
      final productModel = ProductModel(
        id: product.id,
        title: product.title,
        category: product.category,
        price: product.price,
        stock: product.stock,
      );
      final newProductModel = await dataSource.addProduct(productModel);
      return newProductModel;
    } on ApiExceptions {
      rethrow;
    } on SocketException {
      throw FetchDataException("No Internet connection.");
    } catch (e) {
      throw ApiExceptions("Repository error: ${e.toString()}");
    }
  }

  @override
  Future<Product> updateProduct(Product product) async {
    try {
      final productModel = ProductModel(
        id: product.id,
        title: product.title,
        category: product.category,
        price: product.price,
        stock: product.stock,
      );
      final updatedProductModel = await dataSource.updateProduct(productModel);
      return updatedProductModel;
    } on ApiExceptions {
      rethrow;
    } on SocketException {
      throw FetchDataException("No Internet connection.");
    } catch (e) {
      throw ApiExceptions("Repository error: ${e.toString()}");
    }
  }

  @override
  Future<void> deleteProduct(int id) async {
    try {
      await dataSource.deleteProduct(id);
    } on ApiExceptions {
      rethrow;
    } on SocketException {
      throw FetchDataException("No Internet connection.");
    } catch (e) {
      throw ApiExceptions("Repository error: ${e.toString()}");
    }
  }
}