import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza/core/routing/routes.dart';
import 'package:laza/features/auth/login/controller/login_cubit.dart';
import 'package:laza/features/auth/login/login_screen.dart';
import 'package:laza/features/auth/register_options/register_options_screen.dart';
import 'package:laza/features/auth/sign_up/sign_up_screen.dart';
import 'package:laza/features/home/data/model/products_response.dart';
import 'package:laza/features/navigation_menu/navigation_menu.dart';
import 'package:laza/features/product_details/product_details_screen.dart';
import 'package:laza/features/cart/cart_screen.dart';

import '../../features/auth/forgot_password/forgot_password_screen.dart';
import '../../features/auth/sign_up/controller/register_cubit.dart';
import '../../features/auth/verify_code/controller/cubit/verify_email_cubit.dart';
import '../../features/auth/verify_code/verify_code_screen.dart';
import '../../features/cart/controller/cubit/cart_cubit.dart';
import '../service_locator/dependency_injections.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.registerOptionsScreen:
        return MaterialPageRoute(
          builder: (_) => RegisterOptionsScreen(),
        );

      case Routes.signUpScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<RegisterCubit>(),
            child: SignUpScreen(),
          ),
        );

      case Routes.verifyCodeScreen:
        final email = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<VerifyEmailCubit>(),
            child: VerifyCodeScreen(email: email),
          ),
        );

      case Routes.loginScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<LoginCubit>(),
            child: LoginScreen(),
          ),
        );

      case Routes.forgotPasswordScreen:
        return MaterialPageRoute(
          builder: (_) => ForgotPasswordScreen(),
        );

      case Routes.navigationMenu:
        return MaterialPageRoute(
          builder: (_) => NavigationMenu(),
        );

      case Routes.productDetailsScreen:
        final product = settings.arguments as Items;
        return MaterialPageRoute(
          builder: (_) => ProductDetailsScreen(product: product),
        );

      case Routes.cartScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<CartCubit>(),
            child: const CartScreen(),
          ),
        );

      default:
        return null;
    }
  }
}
