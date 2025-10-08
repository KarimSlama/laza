import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laza/features/auth/sign_up/controller/register_cubit.dart';

import '../../../../core/common/widgets/text_form/custom_text_field.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/validator.dart';
import '../../../../core/helper/helper_functions.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  bool _rememberMe = false;
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RegisterCubit>();
    return Form(
      key: cubit.formKey,
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(horizontal: 16),
        child: Column(
          spacing: 16.h,
          children: [
            // Username Field
            CustomTextField(
              controller: cubit.firstNameController,
              label: AppStrings.firstName,
              hintText: AppStrings.firstNameHint,
              validator: (value) =>
                  Validator.validateEmptyText('first-name', value),
              showValidIcon: cubit.firstNameController.text.isNotEmpty,
              onChanged: (value) => setState(() {}),
            ),

            CustomTextField(
              controller: cubit.lastNameController,
              label: AppStrings.lastName,
              hintText: AppStrings.lastNameHint,
              validator: (value) =>
                  Validator.validateEmptyText('last-name', value),
              showValidIcon: cubit.lastNameController.text.isNotEmpty,
              onChanged: (value) => setState(() {}),
            ),

            // Password Field
            CustomTextField(
              controller: cubit.passwordController,
              label: AppStrings.password,
              hintText: AppStrings.passwordHint,
              isPassword: true,
              isSuffixExist: true,
              isPasswordVisible: _isPasswordVisible,
              onPasswordToggle: () {
                setState(() {
                  _isPasswordVisible = !_isPasswordVisible;
                });
              },
              validator: (value) => Validator.validatePassword(value),
              passwordStrength: AppHelperFunctions.getPasswordStrength(
                  cubit.passwordController.text),
              passwordStrengthColor:
                  AppHelperFunctions.getPasswordStrengthColor(
                AppHelperFunctions.getPasswordStrength(
                    cubit.passwordController.text),
              ),
              onChanged: (value) => setState(() {}),
            ),

            // Email Field
            CustomTextField(
              controller: cubit.emailController,
              label: AppStrings.emailAddress,
              hintText: AppStrings.emailHint,
              keyboardType: TextInputType.emailAddress,
              validator: (value) => Validator.validateEmail(value),
              showValidIcon: cubit.emailController.text.isNotEmpty &&
                  Validator.validateEmail(cubit.emailController.text) == null,
              onChanged: (value) => setState(() {}),
            ),

            // Remember Me Switch
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppStrings.rememberMe,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Switch(
                  value: _rememberMe,
                  onChanged: (value) {
                    setState(() {
                      _rememberMe = value;
                    });
                  },
                  activeColor: Colors.green,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
