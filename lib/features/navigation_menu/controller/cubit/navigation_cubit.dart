import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza/core/service_locator/dependency_injections.dart';
import 'package:laza/features/cart/controller/cubit/cart_cubit.dart';

import '../../../cart/cart_screen.dart';
import '../../../home/home_screen.dart';
import '../../../profile/profile_screen.dart';
import '../../../wishlist/wishlist_screen.dart';

class NavigationCubit extends Cubit<int> {
  NavigationCubit() : super(0);

  final screens = [
    const HomeScreen(),
    const WishlistScreen(),
    BlocProvider(
      create: (context) => getIt<CartCubit>()..loadLocalCart(),
      child: const CartScreen(),
    ),
    const ProfileScreen(),
  ];

  void changeTab(int index) => emit(index);
}
