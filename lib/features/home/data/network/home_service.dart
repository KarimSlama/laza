import 'package:dio/dio.dart';
import 'package:laza/features/home/data/model/category_response.dart';
import 'package:laza/features/home/data/network/home_constants.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../core/networking/api_constants.dart';
import '../model/products_request.dart';
import '../model/products_response.dart';

part 'home_service.g.dart';

@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class HomeService {
  factory HomeService(Dio dio, {String baseUrl}) = _HomeService;

  @GET(HomeConstants.categories)
  Future<CategoryResponse> fetchCategories();

  @GET(HomeConstants.products)
  Future<ProductsResponse> fetchProducts(@Body() ProductsRequest request);
}
