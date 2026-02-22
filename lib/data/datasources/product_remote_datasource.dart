import 'dart:io';

import 'package:dio/dio.dart';

import '../../core/constants/api_constants.dart';
import '../models/product_detail_model.dart';

/// Remote data source for product API.
class ProductRemoteDataSource {
  ProductRemoteDataSource({Dio? dio})
      : _dio = dio ?? Dio(BaseOptions(baseUrl: ApiConstants.baseUrl));

  final Dio _dio;

  /// Fetches products with pagination.
  /// GET https://dummyjson.com/products?page=1&limit=10
  Future<Map<String, dynamic>> getProducts({
    required int page,
    required int limit,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiConstants.productsPath,
        queryParameters: {'page': page, 'limit': limit},
      );

      if (response.data == null) {
        throw const ApiException('Empty response');
      }
      return response.data!;
    } catch (e, _) {
      throw _toApiException(e);
    }
  }

  /// Fetches single product detail by id.
  /// GET https://dummyjson.com/products/1
  Future<ProductDetailModel> getProductDetail(int id) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '${ApiConstants.productsPath}/$id',
      );

      if (response.data == null) {
        throw const ApiException('Empty response');
      }
      return ProductDetailModel.fromJson(response.data!);
    } catch (e, _) {
      throw _toApiException(e);
    }
  }

  static ApiException _toApiException(Object e) {
    if (e is ApiException) return e;
    if (e is DioException) {
      switch (e.type) {
        case DioExceptionType.connectionError:
        case DioExceptionType.connectionTimeout:
          return const ApiException(
            'No internet connection. Please check your network and try again.',
          );
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.sendTimeout:
          return const ApiException(
            'Request timed out. Please check your connection and try again.',
          );
        case DioExceptionType.badResponse:
          return ApiException(
            'Server error: ${e.response?.statusCode ?? 'Unknown'}',
          );
        default:
          final msg = e.message ?? e.toString();
          if (msg.contains('Failed host lookup') ||
              msg.contains('SocketException') ||
              msg.contains('Connection refused')) {
            return const ApiException(
              'No internet connection. Please check your network and try again.',
            );
          }
          return ApiException(msg);
      }
    }
    if (e is SocketException) {
      return const ApiException(
        'No internet connection. Please check your network and try again.',
      );
    }
    return ApiException(e.toString());
  }
}

class ApiException implements Exception {
  const ApiException(this.message);
  final String message;
  @override
  String toString() => 'ApiException: $message';
}
