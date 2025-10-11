import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza/features/home/data/repository/category_repository.dart';
import 'package:laza/features/home/data/repository/products_repository.dart';

import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final CategoryRepository categoryRepository;
  final ProductsRepository productsRepository;
  HomeCubit(this.categoryRepository, this.productsRepository)
      : super(InitialState());

  void fetchCategories() async {
    emit(CategoriesLoading());
    final result = await categoryRepository.fetchCategories();

    result.when(
      success: (categories) => emit(CategoriesSuccess(categories)),
      failure: (errorHandler) =>
          emit(CategoriesError(errorHandler.errorModel.message.toString())),
    );
  }

  void fetchProducts() async {
    emit(ProductsLoading());
    final result = await productsRepository.fetchProducts();

    result.when(success: (products) {
      print('in cubit products ${products.items.length}');
      emit(ProductsSuccess(products));
    }, failure: (errorHandler) {
      print(
          'error with products cbit is ${errorHandler.errorModel.message.toString()}');
      emit(CategoriesError(errorHandler.errorModel.message.toString()));
    });
  }
}
