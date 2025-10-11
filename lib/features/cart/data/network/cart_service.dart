import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:laza/features/cart/data/model/cart_response.dart';

import '../../../../core/networking/api_constants.dart';
import '../model/add_to_cart_request.dart';
import '../model/update_cart_item_request.dart';
import 'cart_ep_contants.dart';

part 'cart_service.g.dart';

@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class CartService {
  factory CartService(Dio dio, {String baseUrl}) = _CartService;

  @GET(CartEpConstants.cart)
  Future<CartResponse> getCart();

  @POST(CartEpConstants.cartItems)
  Future<CartResponse> addToCart(@Body() AddToCartRequest request);
}
