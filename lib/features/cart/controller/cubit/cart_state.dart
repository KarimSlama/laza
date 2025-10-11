import 'package:laza/features/cart/data/model/cart_response.dart';

sealed class CartState {}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final CartResponse cart;
  CartLoaded(this.cart);
}

class CartError extends CartState {
  final String message;
  CartError(this.message);
}

class CartItemCountLoaded extends CartState {
  final int count;
  CartItemCountLoaded(this.count);
}
