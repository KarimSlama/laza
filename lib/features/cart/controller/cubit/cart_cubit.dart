import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza/features/cart/data/model/cart_response.dart';
import 'package:laza/features/cart/data/repository/cart_repository.dart';
import 'dart:convert';

import '../../../../core/helper/share_preference.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final CartRepository cartRepository;
  CartCubit(this.cartRepository) : super(CartInitial());

  final List<CartItem> cart = [];

  void loadCart() async {
    emit(CartLoading());
    final result = await cartRepository.getCart();

    result.when(
      success: (cartResponse) {
        cart.addAll(cartResponse.items);
        _saveCartLocally(cartResponse);
        emit(CartLoaded(cartResponse));
      },
      failure: (error) => emit(CartError(error.toString())),
    );
  }

  Future<void> loadCartFromAPI() async {
    final result = await cartRepository.getCart();

    result.when(
      success: (cartResponse) {
        cart.addAll(cartResponse.items);
        _saveCartLocally(cartResponse);
        emit(CartLoaded(cartResponse));
      },
      failure: (error) => emit(CartError(error.toString())),
    );
  }

  Future<void> addToCart(String productId, String size,
      {int quantity = 1}) async {
    emit(CartLoading());

    final result = await cartRepository.addToCart(productId, quantity, size);

    result.when(
      success: (cartResponse) {
        _saveCartLocally(cartResponse);
        emit(CartLoaded(cartResponse));
      },
      failure: (error) => emit(CartError(error.toString())),
    );
  }

  Future<void> updateQuantity(String productId, int newQuantity) async {
    if (state is! CartLoaded) return;

    final currentState = state as CartLoaded;
    final updatedItems = currentState.cart.items.map((item) {
      if (item.productId == productId) {
        final pricePerUnit = item.totalPrice / item.quantity;
        final newTotalPrice = pricePerUnit * newQuantity;

        return CartItem(
          itemId: item.itemId,
          productId: item.productId,
          productName: item.productName,
          productCoverUrl: item.productCoverUrl,
          productStock: item.productStock,
          weightInGrams: item.weightInGrams,
          quantity: newQuantity,
          discountPercentage: item.discountPercentage,
          totalPrice: newTotalPrice,
        );
      }
      return item;
    }).toList();

    final updatedCart = CartResponse(items: updatedItems);

    await _saveCartLocally(updatedCart);

    emit(CartLoaded(updatedCart));
  }

  Future<void> incrementQuantity(String productId) async {
    if (state is! CartLoaded) return;

    final currentState = state as CartLoaded;
    final item = currentState.cart.items.firstWhere(
      (item) => item.productId == productId,
      orElse: () => throw Exception('Item not found'),
    );

    await updateQuantity(productId, item.quantity + 1);
  }

  Future<void> decrementQuantity(String productId) async {
    if (state is! CartLoaded) return;

    final currentState = state as CartLoaded;
    final item = currentState.cart.items.firstWhere(
      (item) => item.productId == productId,
      orElse: () => throw Exception('Item not found'),
    );

    if (item.quantity > 1) {
      await updateQuantity(productId, item.quantity - 1);
    } else {
      await removeFromCart(productId);
    }
  }

  Future<void> removeFromCart(String productId) async {
    if (state is! CartLoaded) return;

    final currentState = state as CartLoaded;
    final updatedItems = currentState.cart.items
        .where((item) => item.productId != productId)
        .toList();

    final updatedCart = CartResponse(items: updatedItems);

    if (updatedItems.isEmpty) {
      await SharedPreference.removeData('local_cart');
    } else {
      await _saveCartLocally(updatedCart);
    }

    emit(CartLoaded(updatedCart));
  }

  Future<void> _saveCartLocally(CartResponse cart) async {
    final cartJson = jsonEncode(cart.toJson());
    await SharedPreference.setData('local_cart', cartJson);
  }

  Future<void> loadLocalCart() async {
    emit(CartLoading());

    try {
      final cartJson = await SharedPreference.getString('local_cart');
      if (cartJson != null && cartJson.isNotEmpty) {
        final cartMap = jsonDecode(cartJson);
        final cart = CartResponse.fromJson(cartMap);
        if (cart.items.isNotEmpty) {
          emit(CartLoaded(cart));
        } else {
          emit(CartLoaded(CartResponse(items: [])));
        }
      } else {
        await loadCartFromAPI();
      }
    } catch (e) {
      emit(CartError('Error loading local cart: $e'));
    }
  }
}
