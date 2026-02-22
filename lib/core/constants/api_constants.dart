/// API base URL and endpoint constants.
/// List: https://dummyjson.com/products?page=1&limit=10
/// Detail: https://dummyjson.com/products/1
class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://dummyjson.com';
  static const String productsPath = '/products';
  static const int defaultPageSize = 10;
}
