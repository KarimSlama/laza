import 'package:json_annotation/json_annotation.dart';
part 'products_request.g.dart';

@JsonSerializable()
class ProductsRequest {
  final String? searchTerm;
  final String? category;
  final double? minPrice;
  final double? maxPrice;
  final bool? isInStock;
  final String? sortBy;
  final String? sortOrder;
  final int? page;
  final int? pageSize;

const  ProductsRequest({
    this.searchTerm,
    this.category,
    this.minPrice,
    this.maxPrice,
    this.isInStock,
    this.sortBy,
    this.sortOrder,
    this.page = 1,
    this.pageSize = 1,
  });


  Map<String, dynamic> toJson() => _$ProductsRequestToJson(this);

}