import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laza/core/constants/app_strings.dart';
import 'package:laza/features/auth/sign_up/controller/register_cubit.dart';
import 'package:laza/features/auth/sign_up/widget/register_bloc_listener.dart';

import '../../../core/common/widgets/buttons/main_elevated_button.dart';
import '../../../core/common/widgets/texts/headline_text.dart';

import 'widget/sign_up_form.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          spacing: 30.h,
          children: [
            HeadlineText(text: AppStrings.signUp),
            SignUpForm(),
            RegisterBlocListener(),
          ],
        ),
      ),
      bottomNavigationBar: MainElevatedButton(
        text: AppStrings.signUp,
        onPressed: () {
          if (context.read<RegisterCubit>().formKey.currentState!.validate()) {
            context.read<RegisterCubit>().register();
          }
        },
      ),
    );
  }
}
