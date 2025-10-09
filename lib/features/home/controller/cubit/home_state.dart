import 'package:laza/features/home/data/model/category_response.dart';

import '../../data/model/products_response.dart';

sealed class HomeState {}

class InitialState extends HomeState {
  InitialState();
}

class CategoriesLoading extends HomeState {}

class CategoriesSuccess extends HomeState {
  final CategoryResponse categories;
  CategoriesSuccess(this.categories);
}

class CategoriesError extends HomeState {
  final String error;

  CategoriesError(this.error);
}




class ProductsLoading extends HomeState {}

class ProductsSuccess extends HomeState {
  final ProductsResponse products;
  ProductsSuccess(this.products);
}

class ProductsError extends HomeState {
  final String error;

  ProductsError(this.error);
}
