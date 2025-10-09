// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'products_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductsRequest _$ProductsRequestFromJson(Map<String, dynamic> json) =>
    ProductsRequest(
      searchTerm: json['searchTerm'] as String?,
      category: json['category'] as String?,
      minPrice: (json['minPrice'] as num?)?.toDouble(),
      maxPrice: (json['maxPrice'] as num?)?.toDouble(),
      isInStock: json['isInStock'] as bool?,
      sortBy: json['sortBy'] as String?,
      sortOrder: json['sortOrder'] as String?,
      page: (json['page'] as num?)?.toInt() ?? 1,
      pageSize: (json['pageSize'] as num?)?.toInt() ?? 1,
    );

Map<String, dynamic> _$ProductsRequestToJson(ProductsRequest instance) =>
    <String, dynamic>{
      'searchTerm': instance.searchTerm,
      'category': instance.category,
      'minPrice': instance.minPrice,
      'maxPrice': instance.maxPrice,
      'isInStock': instance.isInStock,
      'sortBy': instance.sortBy,
      'sortOrder': instance.sortOrder,
      'page': instance.page,
      'pageSize': instance.pageSize,
    };
