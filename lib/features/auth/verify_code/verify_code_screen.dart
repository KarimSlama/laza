import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:laza/core/common/widgets/buttons/main_elevated_button.dart';
import 'package:laza/core/common/widgets/texts/headline_text.dart';
import 'package:laza/core/common/widgets/texts/text_span.dart';
import 'package:laza/core/constants/app_colors.dart';
import 'package:laza/core/constants/app_strings.dart';
import 'package:laza/core/constants/spacing.dart';
import 'package:laza/features/auth/verify_code/controller/cubit/verify_email_cubit.dart';
import 'package:laza/gen/assets.gen.dart';

import '../../../core/common/widgets/text_form/custom_text_field.dart';
import 'widgets/verify_code_bloc_listener.dart';

class VerifyCodeScreen extends StatefulWidget {
  final String email;
  const VerifyCodeScreen({super.key, required this.email});

  @override
  State<VerifyCodeScreen> createState() => _VerifyCodeScreenState();
}

class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
  final List<TextEditingController> codeControllers = List.generate(
    6,
    (index) => TextEditingController(),
  );
  final List<FocusNode> focusNodes = List.generate(6, (index) => FocusNode());

  Timer? _timer;
  int remainingSeconds = 20;

  @override
  Widget build(BuildContext context) {
    final verifyCodeFormKey = GlobalKey<FormState>();

    final verifyCubit = context.read<VerifyEmailCubit>();
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          spacing: 10.h,
          children: [
            HeadlineText(text: AppStrings.verificationCode),
            SvgPicture.asset(Assets.images.verifyCodeImg),
            Form(
              key: verifyCodeFormKey,
              child: Row(
                spacing: 7.w,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ...List.generate(
                    6,
                    (index) {
                      return SizedBox(
                        width: 50.w,
                        child: CustomTextField(
                          keyboardType: TextInputType.number,
                          controller: codeControllers[index],
                          textAlign: TextAlign.center,
                          fillColor: Colors.grey[100],
                          autofillHints: const [AutofillHints.oneTimeCode],
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(1),
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return '';
                            }
                            return null;
                          },
                          onChanged: (value) {
                            if (value.length == 1) {
                              if (index < 5) {
                                FocusScope.of(context).nextFocus();
                              } else {
                                FocusScope.of(context).unfocus();
                              }
                            } else if (value.isEmpty) {
                              if (index > 0) {
                                FocusScope.of(context).previousFocus();
                              }
                            }
                          },
                          hintText: '0',
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: remainingSeconds == 0
                  ? () {
                      verifyCubit.resendOtp(widget.email);
                      setState(() => remainingSeconds = 20);
                      startTimer();
                    }
                  : null,
              child: SpanText(
                text: '00:${remainingSeconds.toString().padLeft(2, '0')}',
                actionText: 'Resend code',
                isSmall: true,
                actionTextStyle: TextStyle(
                  color: remainingSeconds == 0
                      ? AppColors.primary
                      : AppColors.grey.withValues(alpha: 0.5),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            verticalSpace(10),
            VerifyCodeBlocListener(onWrongCode: () {
              for (var controller in codeControllers) {
                controller.clear();
              }
              FocusScope.of(context).requestFocus(focusNodes[0]);
            }),
          ],
        ),
      ),
      bottomNavigationBar: MainElevatedButton(
        text: 'Confirm Code',
        onPressed: () {
          if (verifyCodeFormKey.currentState!.validate()) {
            final String fullCode =
                codeControllers.map((controller) => controller.text).join();
            verifyCubit.verifyEmail(widget.email, fullCode);
          }
        },
      ),
    );
  }

  void startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds > 0) {
        setState(() => remainingSeconds--);
      } else {
        timer.cancel();
        context.read<VerifyEmailCubit>().resendOtp(widget.email);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (var controller in codeControllers) {
      controller.dispose();
    }
    for (var node in focusNodes) {
      node.dispose();
    }
    super.dispose();
  }
}
