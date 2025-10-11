import 'package:json_annotation/json_annotation.dart';
part 'products_response.g.dart';

@JsonSerializable()
class ProductsResponse {
  final List<Items> items;

  const ProductsResponse({required this.items});

  factory ProductsResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductsResponseFromJson(json);
}

@JsonSerializable()
class Items {
  final String id;
  final String productCode;
  final String name;
  final String description;
  final String coverPictureUrl;
  final double price;
  final int stock;
  final double weight;
  final String color;
  final double rating;
  final int reviewsCount;
  final List<String> categories;

  const Items(
      {required this.id,
      required this.productCode,
      required this.name,
      required this.description,
      required this.coverPictureUrl,
      required this.price,
      required this.stock,
      required this.weight,
      required this.color,
      required this.rating,
      required this.reviewsCount,
      required this.categories});

  factory Items.fromJson(Map<String, dynamic> json) =>
      _$ItemsFromJson(json);
}
