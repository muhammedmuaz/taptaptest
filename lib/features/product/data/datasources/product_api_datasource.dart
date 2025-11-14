import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:taptaptest/core/error/exceptions.dart';
import 'package:taptaptest/features/product/data/models/product_model.dart';

class ProductListResponse {
  final List<ProductModel> products;
  final int total;
  ProductListResponse({required this.products, required this.total});
}

class ProductApiDataSource {
  final http.Client client;
  final String _baseUrl = 'https://dummyjson.com';

  ProductApiDataSource({required this.client});

  Future<ProductListResponse> getProducts(int limit, int skip) async {
    try {
      final response = await client.get(
        Uri.parse('$_baseUrl/products?limit=$limit&skip=$skip'),
        headers: {'Content-Type': 'application/json'},
      );
      final dynamic data = _handleResponse(response);
      final List<dynamic> productList = data['products'];
      return ProductListResponse(
        products: productList.map((json) => ProductModel.fromJson(json)).toList(),
        total: data['total'],
      );
    } on SocketException {
      throw FetchDataException("No Internet connection.");
    } on ApiExceptions {
      rethrow;
    } catch (e) {
      throw ApiExceptions("An unexpected error occurred: ${e.toString()}");
    }
  }

  Future<ProductListResponse> searchProducts(String query, int limit, int skip) async {
    try {
      final response = await client.get(
        Uri.parse('$_baseUrl/products/search?q=$query&limit=$limit&skip=$skip'),
        headers: {'Content-Type': 'application/json'},
      );
      final dynamic data = _handleResponse(response);
      final List<dynamic> productList = data['products'];
      return ProductListResponse(
        products: productList.map((json) => ProductModel.fromJson(json)).toList(),
        total: data['total'],
      );
    } on SocketException {
      throw FetchDataException("No Internet connection.");
    } on ApiExceptions {
      rethrow;
    } catch (e) {
      throw ApiExceptions("An unexpected error occurred: ${e.toString()}");
    }
  }

  Future<ProductListResponse> getProductsByCategory(String category, int limit, int skip) async {
     try {
      final response = await client.get(
        Uri.parse('$_baseUrl/products/category/$category?limit=$limit&skip=$skip'),
        headers: {'Content-Type': 'application/json'},
      );
      final dynamic data = _handleResponse(response);
      final List<dynamic> productList = data['products'];
      return ProductListResponse(
        products: productList.map((json) => ProductModel.fromJson(json)).toList(),
        total: data['total'],
      );
    } on SocketException {
      throw FetchDataException("No Internet connection.");
    } on ApiExceptions {
      rethrow;
    } catch (e) {
      throw ApiExceptions("An unexpected error occurred: ${e.toString()}");
    }
  }

  Future<ProductModel> addProduct(ProductModel product) async {
    try {
      final response = await client.post(
        Uri.parse('$_baseUrl/products/add'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(product.toJson()),
      );

      final dynamic data = _handleResponse(response);
      return ProductModel.fromJson(data);

    } on SocketException {
      throw FetchDataException("No Internet connection.");
    } on ApiExceptions {
      rethrow;
    } catch (e) {
      throw ApiExceptions("An unexpected error occurred: ${e.toString()}");
    }
  }

  Future<ProductModel> updateProduct(ProductModel product) async {
    try {
      final response = await client.put(
        Uri.parse('$_baseUrl/products/${product.id}'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(product.toJson()),
      );

      final dynamic data = _handleResponse(response);
      return ProductModel.fromJson(data);
      
    } on SocketException {
      throw FetchDataException("No Internet connection.");
    } on ApiExceptions {
      rethrow;
    } catch (e) {
      throw ApiExceptions("An unexpected error occurred: ${e.toString()}");
    }
  }

  Future<void> deleteProduct(int id) async {
    try {
      final response = await client.delete(
        Uri.parse('$_baseUrl/products/$id'),
        headers: {'Content-Type': 'application/json'},
      );
      _handleResponse(response);
    } on SocketException {
      throw FetchDataException("No Internet connection.");
    } on ApiExceptions {
      rethrow;
    } catch (e) {
      throw ApiExceptions("An unexpected error occurred: ${e.toString()}");
    }
  }

  dynamic _handleResponse(http.Response response) {
    final responseBody = json.decode(response.body);
    final String? message = responseBody is Map ? responseBody['message'] : null;

    switch (response.statusCode) {
      case 200:
      case 201:
        return responseBody;
      case 400:
        throw BadRequestException(message);
      case 401:
        throw UnauthorisedException(message);
      case 403:
        throw ForbiddenException(message);
      case 404:
        throw ApiNotFoundException(
          "Resource not found (URL: ${response.request?.url})",
        );
      case 409:
        throw ConflictException(message);
      case 422:
        throw UnprocessableEntityException(message);
      case 500:
        throw InternalServerException(message);
      case 503:
        throw ServiceUnavailableException(message);
      default:
        throw FetchDataException(
          "Error occurred with status code: ${response.statusCode}",
        );
    }
  }
}