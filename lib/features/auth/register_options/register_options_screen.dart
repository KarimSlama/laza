import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laza/core/common/widgets/texts/text_span.dart';
import 'package:laza/core/constants/app_colors.dart';
import 'package:laza/core/constants/app_strings.dart';
import 'package:laza/core/helper/extensions.dart';
import 'package:laza/gen/assets.gen.dart';

import '../../../core/common/widgets/buttons/main_elevated_button.dart';
import '../../../core/common/widgets/texts/headline_text.dart';
import '../../../core/routing/routes.dart';

class RegisterOptionsScreen extends StatelessWidget {
  const RegisterOptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding:
            const EdgeInsetsDirectional.symmetric(vertical: 10, horizontal: 12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            HeadlineText(text: AppStrings.letsGetStarted),
            Column(
              spacing: 10.h,
              children: [
                MainElevatedButton(
                  image: Assets.icons.facebook,
                  text: AppStrings.facebook,
                  color: AppColors.blue,
                  onPressed: () {},
                ),
                MainElevatedButton(
                  image: Assets.icons.twitter,
                  text: AppStrings.twitter,
                  color: AppColors.lightBlue,
                  onPressed: () {},
                ),
                MainElevatedButton(
                  image: Assets.icons.google,
                  text: AppStrings.google,
                  color: AppColors.red,
                  onPressed: () {},
                ),
              ],
            ),
            SpanText(
              text: AppStrings.alreadyHaveAnAccount,
              actionText: AppStrings.signIn,
              isSmall: true,
              actionTextOnTap: () => print('navigation to login'),
            )
          ],
        ),
      ),
      bottomNavigationBar: MainElevatedButton(
        text: AppStrings.createAnAccount,
        onPressed: () => context.pushNamed(Routes.signUpScreen),
        padding: EdgeInsetsDirectional.all(22.r),
      ),
    );
  }
}
