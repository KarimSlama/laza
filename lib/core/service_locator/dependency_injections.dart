import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:laza/core/networking/dio_factory.dart';
import 'package:laza/features/auth/login/data/repository/login_repository.dart';
import 'package:laza/features/auth/sign_up/controller/register_cubit.dart';
import 'package:laza/features/auth/sign_up/data/network/register_service.dart';
import 'package:laza/features/auth/sign_up/data/repository/register_repository.dart';
import 'package:laza/features/auth/verify_code/controller/cubit/verify_email_cubit.dart';
import 'package:laza/features/auth/verify_code/data/network/verify_email_service.dart';
import 'package:laza/features/auth/verify_code/data/repository/verify_email_repository.dart';
import 'package:laza/features/home/controller/cubit/home_cubit.dart';
import 'package:laza/features/home/data/network/home_service.dart';
import 'package:laza/features/home/data/repository/category_repository.dart';
import 'package:laza/features/home/data/repository/products_repository.dart';
import 'package:laza/features/cart/controller/cubit/cart_cubit.dart';
import 'package:laza/features/cart/data/repository/cart_repository.dart';
import 'package:laza/features/cart/data/network/cart_service.dart';
import 'package:laza/features/product_details/controller/cubit/review_cubit.dart';
import 'package:laza/features/product_details/data/repository/review_repository.dart';

import '../../features/auth/login/controller/login_cubit.dart';
import '../../features/auth/login/data/network/login_service.dart';
import '../../features/product_details/data/network/review_service.dart';

final getIt = GetIt.instance;

Future<void> setUpGetIt() async {
  Dio dio = DioFactory.getDio();

  /// SERVICE
  getIt.registerLazySingleton<RegisterService>(() => RegisterService(dio));

  getIt.registerLazySingleton<LoginService>(() => LoginService(dio));

  getIt
      .registerLazySingleton<VerifyEmailService>(() => VerifyEmailService(dio));

  getIt.registerLazySingleton<HomeService>(() => HomeService(dio));

  /// REPOSITORY
  getIt.registerLazySingleton<RegisterRepository>(
      () => RegisterRepository(getIt()));

  getIt.registerLazySingleton<VerifyEmailRepository>(
      () => VerifyEmailRepository(getIt()));

  getIt.registerLazySingleton<LoginRepository>(() => LoginRepository(getIt()));

  getIt.registerLazySingleton<CategoryRepository>(
      () => CategoryRepository(getIt()));
  getIt.registerLazySingleton<ProductsRepository>(
      () => ProductsRepository(getIt()));

  getIt.registerLazySingleton<CartService>(() => CartService(dio));
  getIt.registerLazySingleton<ReviewService>(() => ReviewService(dio));

  getIt.registerLazySingleton<CartRepository>(
      () => CartRepository(getIt()));

  getIt.registerLazySingleton<ReviewRepository>(
      () => ReviewRepository(getIt()));

  /// CUBIT
  getIt.registerFactory<RegisterCubit>(() => RegisterCubit(getIt()));

  getIt.registerFactory<VerifyEmailCubit>(() => VerifyEmailCubit(getIt()));
  getIt.registerFactory<LoginCubit>(() => LoginCubit(getIt()));

  getIt.registerFactory<HomeCubit>(() => HomeCubit(getIt(), getIt()));
  
  getIt.registerSingleton<CartCubit>(CartCubit(getIt()));
  
  getIt.registerFactory<ReviewCubit>(() => ReviewCubit(getIt()));
}
