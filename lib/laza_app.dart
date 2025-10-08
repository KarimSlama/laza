import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laza/core/constants/app_strings.dart';
import 'package:laza/core/constants/constants.dart';
import 'package:laza/core/routing/app_router.dart';
import 'package:laza/core/routing/routes.dart';
import 'package:laza/core/theme/dark_theme.dart';
import 'package:laza/core/theme/light_theme.dart';

class LazaApp extends StatelessWidget {
  final AppRouter appRouter;
  const LazaApp({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) => MaterialApp(
        title: AppStrings.appTitle,
        theme: themeLight,
        darkTheme: themeDark,
        debugShowCheckedModeBanner: false,
        initialRoute: isLoggedUser ? Routes.navigationMenu : Routes.loginScreen,
        onGenerateRoute: appRouter.generateRoute,
      ),
    );
  }
}
