import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:laza/core/common/widgets/text_form/custom_text_field.dart';
import 'package:laza/gen/assets.gen.dart';

import '../../../core/common/widgets/buttons/main_elevated_button.dart';
import '../../../core/common/widgets/texts/headline_text.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/validator.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 16),
          child: Column(
            spacing: 20.h,
            children: [
              HeadlineText(text: AppStrings.forgotPassword),
              SvgPicture.asset(Assets.images.verifyCodeImg),
              Form(
                child: CustomTextField(
                  controller: emailController,
                  label: AppStrings.emailAddress,
                  hintText: AppStrings.emailHint,
                  isSuffixExist: true,
                  validator: (value) => Validator.validateEmail(value),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: MainElevatedButton(
        text: 'Confirm Email',
        onPressed: () {
          if (formKey.currentState!.validate()) {}
        },
      ),
    );
  }
}
