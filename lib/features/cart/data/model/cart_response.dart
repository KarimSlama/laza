import 'package:json_annotation/json_annotation.dart';

part 'cart_response.g.dart';

@JsonSerializable()
class CartResponse {
  @JsonKey(name: 'cartItems')
  final List<CartItem> items;

  const CartResponse({required this.items});

  factory CartResponse.fromJson(Map<String, dynamic> json) =>
      _$CartResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CartResponseToJson(this);
}

@JsonSerializable()
class CartItem {
  final String itemId;
  final String productId;
  final String productName;
  final String productCoverUrl;
  final int productStock;
  final double weightInGrams;
  final int quantity;
  final int discountPercentage;
  final double totalPrice;

  factory CartItem.fromJson(Map<String, dynamic> json) =>
      _$CartItemFromJson(json);

  CartItem(
      {required this.itemId,
      required this.productId,
      required this.productName,
      required this.productCoverUrl,
      required this.productStock,
      required this.weightInGrams,
      required this.quantity,
      required this.discountPercentage,
      required this.totalPrice});

  Map<String, dynamic> toJson() => _$CartItemToJson(this);
}
