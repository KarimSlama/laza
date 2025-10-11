import 'package:freezed_annotation/freezed_annotation.dart';
part 'category_response.g.dart';

@JsonSerializable()
class CategoryResponse {
  final List<Categories> categories;

  CategoryResponse({required this.categories});

  factory CategoryResponse.fromJson(Map<String, dynamic> json) =>
      _$CategoryResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryResponseToJson(this);
}

@JsonSerializable()
class Categories {
  final String id;
  final String name;
  final String description;
  final String coverPictureUrl;

  Categories(
      {required this.id,
      required this.name,
      required this.description,
      required this.coverPictureUrl});

  factory Categories.fromJson(Map<String, dynamic> json) =>
      _$CategoriesFromJson(json);
}
