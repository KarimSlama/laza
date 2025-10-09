import 'package:laza/features/home/data/model/products_request.dart';

import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../model/products_response.dart';
import '../network/home_service.dart';

class ProductsRepository {
  final HomeService homeService;

  const ProductsRepository(this.homeService);

  Future<ApiResult<ProductsResponse>> fetchProducts({
    int page = 1,
    int pageSize = 10,
  }) async {
    try {
      final response = await homeService.fetchProducts(
        ProductsRequest(page: page, pageSize: pageSize)
      );
      print('First product: ${response.items[0].name}');
      return ApiResult.success(response);
    } catch (error) {
      print('repo error: ${ApiErrorHandler.handle(error).errorModel.message}');
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}