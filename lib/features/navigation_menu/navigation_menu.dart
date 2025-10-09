import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:laza/core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import 'controller/cubit/navigation_cubit.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NavigationCubit(),
      child: const NavigationMenuView(),
    );
  }
}

class NavigationMenuView extends StatelessWidget {
  const NavigationMenuView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationCubit, int>(
      builder: (context, currentIndex) {
        return Scaffold(
          body: context.read<NavigationCubit>().screens[currentIndex],
          bottomNavigationBar: BottomNavigationBar(
            showUnselectedLabels: false,
            selectedIconTheme: IconThemeData(color: AppColors.primary),
            unselectedIconTheme:
                IconThemeData(color: AppColors.grey.withValues(alpha: .5)),
            selectedItemColor: AppColors.primary,
            unselectedItemColor: AppColors.grey,
            showSelectedLabels: true,
            currentIndex: currentIndex,
            onTap: (index) => context.read<NavigationCubit>().changeTab(index),
            items: [
              BottomNavigationBarItem(
                  icon: Icon(Iconsax.home), label: AppStrings.home),
              BottomNavigationBarItem(
                  icon: Icon(Iconsax.heart), label: AppStrings.wishlist),
              BottomNavigationBarItem(
                  icon: Icon(Iconsax.bag_2_copy), label: AppStrings.cart),
              BottomNavigationBarItem(
                  icon: Icon(Iconsax.wallet_1_copy), label: AppStrings.wallet)
            ],
          ),
        );
      },
    );
  }
}
