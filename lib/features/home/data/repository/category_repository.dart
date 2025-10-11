import 'package:laza/core/networking/api_error_handler.dart';
import 'package:laza/core/networking/api_result.dart';
import 'package:laza/features/home/data/model/category_response.dart';
import 'package:laza/features/home/data/network/home_service.dart';

class CategoryRepository {
  final HomeService homeService;

  CategoryRepository(this.homeService);

  Future<ApiResult<CategoryResponse>> fetchCategories() async {
    try {
      final response = await homeService.fetchCategories();

      return ApiResult.success(response);
    } catch (error) {
      print('in cate repo ${ApiErrorHandler.handle(error)}');
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
