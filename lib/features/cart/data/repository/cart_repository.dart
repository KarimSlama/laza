import 'package:laza/core/networking/api_result.dart';
import 'package:laza/core/networking/api_error_handler.dart';
import 'package:laza/features/cart/data/model/cart_response.dart';
import 'package:laza/features/cart/data/network/cart_service.dart';

import '../model/add_to_cart_request.dart';

class CartRepository {
  final CartService cartService;

  const CartRepository(this.cartService);

  Future<ApiResult<CartResponse>> getCart() async {
    try {
      final response = await cartService.getCart();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<CartResponse>> addToCart(String productId, int quantity, String size) async {
    try {
      final request = AddToCartRequest(
        productId: productId,
        quantity: quantity,
        size: size,
      );
      final response = await cartService.addToCart(request);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}

