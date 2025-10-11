import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laza/core/routing/app_router.dart';
import 'package:laza/core/service_locator/dependency_injections.dart';

import 'core/constants/constants.dart';
import 'core/helper/share_preference.dart';
import 'laza_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setUpGetIt();
  await checkIfUserLoggedIn();
  await ScreenUtil.ensureScreenSize();

  runApp(LazaApp(appRouter: AppRouter()));
}

Future<bool> checkIfUserLoggedIn() async {
  try {
    String? userKey = await SharedPreference.getSecureString(Constants.userKey);
    if (userKey != null) {
      isLoggedUser = true;
      Constants.userKey = userKey;
      return true;
    } else {
      isLoggedUser = false;
      return false;
    }
  } catch (e) {
    return false;
  }
}
