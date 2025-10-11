import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laza/core/common/widgets/texts/headline_text.dart';
import 'package:laza/core/common/widgets/texts/text_span.dart';
import 'package:laza/core/constants/app_colors.dart';
import 'package:laza/core/constants/app_strings.dart';
import 'package:laza/core/constants/spacing.dart';
import 'package:laza/core/constants/validator.dart';
import 'package:laza/core/helper/extensions.dart';
import 'package:laza/core/helper/helper_functions.dart';
import 'package:laza/core/routing/routes.dart';
import 'package:laza/features/auth/login/controller/login_cubit.dart';
import 'package:laza/features/auth/login/widget/login_bloc_listener.dart';

import '../../../core/common/widgets/buttons/main_elevated_button.dart';
import '../../../core/common/widgets/text_form/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _rememberMe = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  spacing: 10.h,
                  children: [
                    HeadlineText(text: AppStrings.welcome),
                    Text(
                      AppStrings.pleaseEnterData,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),

              verticalSpace(50),

              CustomTextField(
                controller: _emailController,
                label: AppStrings.emailAddress,
                hintText: AppStrings.emailHint,
                isSuffixExist: true,
                onChanged: (value) => setState(() {}),
                validator: (value) => Validator.validateEmail(value),
              ),
              verticalSpace(20),
              CustomTextField(
                controller: _passwordController,
                label: AppStrings.password,
                hintText: 'HJ@#987834kja',
                isPassword: true,
                isPasswordVisible: _isPasswordVisible,
                isSuffixExist: true,
                onPasswordToggle: () {
                  setState(() {
                    _isPasswordVisible = !_isPasswordVisible;
                  });
                },
                onChanged: (value) => setState(() {}),
                validator: (value) => Validator.validatePassword(value),
              ),

              SizedBox(height: 12.h),

              // Forgot Password
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () =>
                      context.pushNamed(Routes.forgotPasswordScreen),
                  child: Text(
                    AppStrings.forgotPassword,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .apply(color: AppColors.red),
                  ),
                ),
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
              // Terms and Conditions
              SizedBox(height: AppHelperFunctions.screenHeight(context) / 4),
              SpanText(
                  text: AppStrings.termsText,
                  actionText: AppStrings.termsAction,
                  isSmall: true,
                  actionTextOnTap: () {}),
              LoginBlocListener()
            ],
          ),
        ),
      ),
      bottomNavigationBar: MainElevatedButton(
        text: AppStrings.login,
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            context
                .read<LoginCubit>()
                .login(_emailController.text, _passwordController.text);
          }
        },
      ),
    );
  }
}
